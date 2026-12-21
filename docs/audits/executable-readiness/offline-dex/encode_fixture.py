#!/usr/bin/env python3
"""Emit exactly two fixed DEX oracle methods offline. Not a backend or APK.
Compare independently with the existing smali assembler when available.
"""
from pathlib import Path
import hashlib,struct as s,zlib,sys
out=Path(sys.argv[1]); font=(out/'font.bin').read_bytes(); n=len(font)
assert n==70 and max(font)<=31
U16=lambda *v:s.pack('<'+'H'*len(v),*v)
U32=lambda *v:s.pack('<'+'I'*len(v),*v)
def leb(v):
    b=bytearray()
    while v>=128:
        b.append((v&127)|128);v>>=7
    b.append(v);return b
strings=sorted(['I','II','L','LReadiness/FontOracle;','Ljava/lang/Object;','[B','array','row'])
types=sorted(['I','LReadiness/FontOracle;','Ljava/lang/Object;','[B'],key=strings.index)
si,ti=strings.index,types.index
# Header and fixed-size ID tables.
so=112; to=so+4*len(strings); po=to+4*len(types); mo=po+24; co=mo+16; dataoff=co+32
b=bytearray(dataoff); maps=[(0,1,0),(1,len(strings),so),(2,len(types),to),(3,2,po),(5,2,mo),(6,1,co)]
def align():
    while len(b)%4:b.append(0)
def add(data):
    p=len(b); b.extend(data); return p
param=add(U32(1)+U16(ti('I'),0)); maps.append((0x1001,1,param))
stringoff=len(b); offsets=[]
for v in strings: offsets.append(add(leb(len(v))+v.encode()+b'\0'))
maps.append((0x2002,len(strings),stringoff))
align()
# const/16, new-array, fill-array-data, return-object; aligned payload.
a=U16(0x0013,n,0x0023,ti('[B'),0x0026,4,0,0x0011,0x0300,1,n,0)+font
assert len(a)%2==0
def code(insn,regs,ins):
    return U16(regs,ins,0,0)+U32(0,len(insn)//2)+insn
ac=add(code(a,1,0)); align()
# packed-switch, default return -1; 70 constant-return arms, aligned payload.
units=5+3*n; payload=(units+1)&~1
r=U16(0x012b,payload,0,0xf012,0x000f)+b''.join(U16(0x0013,v,0x000f) for v in font)+U16(*([0]*(payload-units)))
r+=U16(0x0100,n)+U32(0)+U32(*(5+3*i for i in range(n)))
rc=add(code(r,2,1)); maps.append((0x2001,2,ac))
cd=add(b'\x00\x00\x02\x00'+leb(0)+leb(9)+leb(ac)+leb(1)+leb(9)+leb(rc)); maps.append((0x2000,1,cd))
align(); mapoff=len(b); maps.append((0x1000,1,mapoff))
b.extend(U32(len(maps)))
for kind,count,offset in sorted(maps,key=lambda v:v[2]): b.extend(U16(kind,0)+U32(count,offset))
b[so:to]=U32(*offsets); b[to:po]=U32(*(si(v) for v in types))
# Protos sort by return type index, then parameters.
b[po:mo]=U32(si('II'),ti('I'),param,si('L'),ti('[B'),0)
b[mo:co]=U16(ti('LReadiness/FontOracle;'),1)+U32(si('array'))+U16(ti('LReadiness/FontOracle;'),0)+U32(si('row'))
b[co:dataoff]=U32(ti('LReadiness/FontOracle;'),0x11,ti('Ljava/lang/Object;'),0,0xffffffff,0,cd,0)
b[:8]=b'dex\n035\0'; b[32:112]=U32(len(b),112,0x12345678,0,0,mapoff,len(strings),so,len(types),to,2,po,0,0,2,mo,1,co,len(b)-dataoff,dataoff)
b[12:32]=hashlib.sha1(b[32:]).digest(); b[8:12]=U32(zlib.adler32(b[12:])&0xffffffff)
(out/'font-oracle.dex').write_bytes(b)
