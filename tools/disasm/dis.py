import sys,subprocess,re,struct,os
sys.path.insert(0,os.path.dirname(__file__))
from traps import name
D=sys.argv[1]; OUT=sys.argv[2]; os.makedirs(OUT,exist_ok=True)
OBJ='/opt/homebrew/bin/m68k-elf-objdump'
jt=open(f'{D}/CODE_0.bin','rb').read()
abovea5,belowa5,jtlen,jtoff=struct.unpack('>IIII',jt[:16])
ents=[]
for i in range(jtlen//8):
    e=jt[16+i*8:24+i*8]
    off,_,seg,_=struct.unpack('>HHHH',e); ents.append((seg,off))
def jtn(n):
    i=(n-32)//8
    if 0<=i<len(ents) and (n-32)%8==2: s,o=ents[i]; return 'JT[%d] -> CODE%d:%04x'%(i,s,o+4)
    return None
segs=sorted(int(f[5:-4]) for f in os.listdir(D) if f.startswith('CODE_'))
with open(f'{OUT}/jumptable.txt','w') as f:
    f.write(f'above A5 {abovea5} below A5 {belowa5} jtlen {jtlen}\n')
    for i,(s,o) in enumerate(ents): f.write('JT[%d] A5+%d: CODE%d:%04x\n'%(i,32+i*8+2,s,o+4))
for s in segs[1:]:
    p=f'{D}/CODE_{s}.bin'
    data=open(p,'rb').read()
    # macsbug names: after 4e75/4e5e+4e75, byte with high bit + ascii
    names={}
    for m in re.finditer(rb'\x4e\x75([\xc1-\xda\xdf][A-Z0-9_%.]{7})',data):
        names[m.start(1)]=chr(m.group(1)[0]&0x7f)+m.group(1)[1:].decode()
    entries={o+4:i for i,(sg,o) in enumerate(ents) if sg==s}
    r=subprocess.run([OBJ,'-b','binary','-m','m68k:68000','-D','--start-address=4',p],capture_output=True,text=True).stdout
    out=[]
    for line in r.splitlines():
        m=re.match(r'\s+([0-9a-f]+):\s+((?:[0-9a-f]{4} ?)+)\s*(.*)',line)
        if not m: continue
        a=int(m.group(1),16); ins=m.group(3); hx=m.group(2).split()
        if not ins.strip():
            if out: out[-1]=out[-1]+'  [+'+' '.join(hx)+']'
            continue
        ann=[]
        if a in entries: out.append(f'\n; ===== entry JT[{entries[a]}] A5+{32+entries[a]*8+2} =====')
        for na,nm in names.items():
            if na<=a<na+8 and na>=a-1: pass
        w=int(hx[0],16)
        if (w&0xF000)==0xA000:
            n=name(w); ins='TRAP '+(n or '$%04X'%w)
        mm=re.search(r'%a5@\((-?\d+)\)',ins)
        if mm and ins.startswith('jsr'):
            j=jtn(int(mm.group(1)))
            if j: ann.append(j)
        mm=re.search(r'(?:jsr|bsrw?|bsrs|jmp)\s+0x([0-9a-f]+)',ins)
        if mm and not ins.startswith('jmp %'):
            t=int(mm.group(1),16)
            if t in names: ann.append(names[t])
        out.append('%04x: %-22s %s%s'%(a,' '.join(hx),ins,('   ; '+'; '.join(ann)) if ann else ''))
    with open(f'{OUT}/CODE{s}.s','w') as f:
        f.write(f'; CODE {s}  size {len(data)}  MacsBug names: '+', '.join('%04x(fn ends)=%s'%(k,v) for k,v in sorted(names.items()))+'\n')
        f.write('\n'.join(out))
print('ok',segs)
