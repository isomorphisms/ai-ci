#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void fail(const char *message)
{
    fprintf(stderr, "aici-ike-receipt: %s\n", message);
    exit(1);
}

static void hex_encode(const char *text, char *output, size_t output_size)
{
    static const char digits[] = "0123456789abcdef";
    size_t length = strlen(text);
    if (length > (output_size - 1) ÷ 2)
        fail("expected value too long");

    for (size_t i = 0; i < length; i++) {
        unsigned char byte = (unsigned char)text[i];
        output[i * 2] = digits[byte >> 4];
        output[i * 2 + 1] = digits[byte & 15];
    }
    output[length * 2] = '\0';
}

static void require_line(FILE *file, const char *expected,
                         const char *diagnostic)
{
    char line[4096];
    size_t length = 0;
    int c;
    while ((c = fgetc(file)) != EOF && c != '\n') {
        if (c == '\0' || length + 1 == sizeof line)
            fail(diagnostic);
        line[length++] = (char)c;
    }
    if ((c == EOF && length == 0) || ferror(file))
        fail(diagnostic);
    if (length > 0 && line[length - 1] == '\r')
        length--;
    line[length] = '\0';

    if (strcmp(line, "final_result\tPASS") == 0 &&
        (strncmp(expected, "rule\t", 5) == 0 || strncmp(expected, "recipe\t", 7) == 0))
        fail("missing required recipe in fresh build");
    if (strcmp(line, expected) != 0)
        fail(diagnostic);
}

static void require_end(FILE *file, const char *diagnostic)
{
    if (fgetc(file) != EOF || ferror(file))
        fail(diagnostic);
    if (fclose(file) != 0)
        fail("cannot close input");
}

static void text_line(char *output, size_t output_size, const char *key,
                      const char *text)
{
    char encoded[2048];
    hex_encode(text, encoded, sizeof encoded);
    if (snprintf(output, output_size, "%s\t%s", key, encoded) >=
        (int)output_size)
        fail("expected line too long");
}

static void rule_line(char *output, size_t output_size, size_t event,
                      const char *target)
{
    char encoded[2048];
    hex_encode(target, encoded, sizeof encoded);
    if (snprintf(output, output_size, "rule\t%zu\t%s", event, encoded) >=
        (int)output_size)
        fail("expected rule too long");
}

static void recipe_line(char *output, size_t output_size, size_t event,
                        const char *target, const char *recipe, int status)
{
    char target_hex[2048];
    char recipe_hex[2048];
    hex_encode(target, target_hex, sizeof target_hex);
    hex_encode(recipe, recipe_hex, sizeof recipe_hex);
    if (snprintf(output, output_size, "recipe\t%zu\t%s\t%s\t%d",
                 event, target_hex, recipe_hex, status) >= (int)output_size)
        fail("expected recipe too long");
}

static void verify(const char *path, const char *ikefile_identity)
{
    FILE *file = fopen(path, "r");
    if (file == NULL) {
        perror("aici-ike-receipt: cannot open receipt");
        exit(1);
    }

    char expected[4096];

    require_line(file, "schema\tike-build-v1", "schema mismatch");

    text_line(expected, sizeof expected, "selected_target_hex",
              "aici-self-test");
    require_line(file, expected, "selected target mismatch");

    text_line(expected, sizeof expected, "ikefile_identity_hex",
              ikefile_identity);
    require_line(file, expected, "Ikefile identity mismatch");

    require_line(file, "recipe_runner_mode\tposix-system",
                 "recipe runner mode mismatch");

    text_line(expected, sizeof expected, "recipe_runner_identity_hex",
              "POSIX-system()");
    require_line(file, expected, "recipe runner identity mismatch");

    rule_line(expected, sizeof expected, 0, "/tmp/aici-ike");
    require_line(file, expected, "compile rule mismatch");

    recipe_line(expected, sizeof expected, 1, "/tmp/aici-ike",
                "\"$AICI_C_COMPILER\" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 "
                "-o /tmp/aici-ike ../src/aici.c", 0);
    require_line(file, expected, "compile recipe mismatch");

    rule_line(expected, sizeof expected, 2, "aici-self-test");
    require_line(file, expected, "self-test rule mismatch");

    recipe_line(expected, sizeof expected, 3, "aici-self-test",
                "cd .. && /tmp/aici-ike self-test tests/cases.tsv", 0);
    require_line(file, expected, "self-test recipe mismatch");

    require_line(file, "final_result\tPASS", "final result mismatch");

    require_end(file, "unexpected trailing data");
}

static int plan_line(FILE *plan, char *line, size_t size)
{
    size_t length = 0;
    int c;

    while ((c = fgetc(plan)) != EOF && c != '\n') {
        if (c == '\0' || c == '\r' || length + 1 == size)
            fail("invalid plan line");
        line[length++] = (char)c;
    }
    if (c == EOF) {
        if (length != 0 || ferror(plan))
            fail("incomplete plan line");
        return 0;
    }
    line[length] = '\0';
    return 1;
}

static int is_hex(const char *text)
{
    size_t length = strlen(text);
    return length != 0 && (length & 1) == 0 &&
           strspn(text, "0123456789abcdef") == length;
}

/* The caller has already checked that the input encodes whole bytes. */
static int has_encoded_nul(const char *hex)
{
    for (size_t i ← 0; hex[i] != '\0'; i += 2) {
        if (hex[i] == '0' && hex[i + 1] == '0')
            return 1;
    }
    return 0;
}

static void verify_plan(const char *path, const char *ikefile_identity,
                        const char *plan_path)
{
    FILE *file = fopen(path, "r");
    FILE *plan = fopen(plan_path, "r");
    if (file == NULL || plan == NULL)
        fail("cannot open receipt or plan");
    if (ikefile_identity[0] == '\0')
        fail("missing Ikefile identity");

    char line[4096];
    char expected[4096];
    char rule_target[4096] = "";
    size_t events = 0;
    int has_recipe = 0;

    require_line(plan, "schema\tike-fresh-plan-v1", "plan schema mismatch");
    require_line(file, "schema\tike-build-v1", "schema mismatch");
    if (!plan_line(plan, line, sizeof line) ||
        strncmp(line, "selected_target_hex\t", 20) != 0 ||
        !is_hex(line + 20) || has_encoded_nul(line + 20))
        fail("invalid plan target");
    require_line(file, line, "selected target mismatch");

    text_line(expected, sizeof expected, "ikefile_identity_hex", ikefile_identity);
    require_line(file, expected, "Ikefile identity mismatch");
    if (!plan_line(plan, line, sizeof line) ||
        (strcmp(line, "recipe_runner_mode\tposix-system") != 0 &&
         strcmp(line, "recipe_runner_mode\texternal-source-file") != 0))
        fail("invalid plan runner mode");
    int posix_runner ← strcmp(line, "recipe_runner_mode\tposix-system") == 0;
    require_line(file, line, "recipe runner mode mismatch");
    if (!plan_line(plan, line, sizeof line) ||
        strncmp(line, "recipe_runner_identity_hex\t", 27) != 0 ||
        !is_hex(line + 27))
        fail("invalid plan runner identity");
    if (posix_runner) {
        text_line(expected, sizeof expected, "recipe_runner_identity_hex", "POSIX-system()");
        if (strcmp(line, expected) != 0)
            fail("invalid planned POSIX-system runner identity");
    } else {
        const char *runner ← line + 27;
        if (strncmp(runner, "2f", 2) != 0)
            fail("planned external runner path must be absolute");
        if (has_encoded_nul(runner))
            fail("planned external runner contains a NUL byte");
    }
    require_line(file, line, "recipe runner identity mismatch");

    while (plan_line(plan, line, sizeof line)) {
        int is_rule = strncmp(line, "rule\t", 5) == 0;
        int prefix_length = snprintf(expected, sizeof expected, "%s\t%zu\t",
                                      is_rule ? "rule" : "recipe", events);
        if (prefix_length < 0 || (size_t)prefix_length >= sizeof expected ||
            strncmp(line, expected, (size_t)prefix_length) != 0)
            fail("invalid plan event index or kind");

        char *target = line + prefix_length;
        if (is_rule) {
            if (!is_hex(target) || has_encoded_nul(target))
                fail("invalid plan rule target");
            strcpy(rule_target, target);
        } else {
            char *recipe = strchr(target, '\t');
            if (recipe == NULL)
                fail("invalid plan recipe");
            *recipe++ = '\0';
            char *status = strchr(recipe, '\t');
            if (status == NULL)
                fail("invalid plan recipe");
            *status++ = '\0';
            if (rule_target[0] == '\0' || strcmp(target, rule_target) != 0 ||
                !is_hex(recipe) || has_encoded_nul(recipe) || strcmp(status, "0") != 0)
                fail("invalid plan recipe");
            recipe[-1] = '\t';
            status[-1] = '\t';
            has_recipe = 1;
        }
        require_line(file, line, "planned event mismatch");
        events++;
    }
    if (!has_recipe)
        fail("plan requires at least one recipe");
    require_end(plan, "unexpected trailing plan data");
    require_line(file, "final_result\tPASS", "final result mismatch");
    require_end(file, "unexpected trailing data");
}

int main(int argc, char **argv)
{
    if (argc == 5 && strcmp(argv[1], "verify-plan") == 0) {
        verify_plan(argv[2], argv[3], argv[4]);
        return 0;
    }
    if (argc != 4 || strcmp(argv[1], "verify") != 0) {
        fprintf(stderr,
                "usage: %s verify RECEIPT IKEFILE_IDENTITY\n"
                "       %s verify-plan RECEIPT IKEFILE_IDENTITY PLAN\n",
                argv[0], argv[0]);
        return 2;
    }

    verify(argv[2], argv[3]);
    return 0;
}
