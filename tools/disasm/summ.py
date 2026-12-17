import re,sys,glob,os
for f in sorted(glob.glob(sys.argv[1]+'/CODE*.s'),key=lambda x:int(re.findall(r'\d+',os.path.basename(x))[0])):
    seg=os.path.basename(f)[:-2]
    cur=None;items=[];out=[]
    def flush():
        if cur: out.append(f'{seg}:{cur} '+' '.join(items))
    jt=''
    for l in open(f):
        if l.startswith('; ===== entry'): jt=l.split()[2]; continue
        m=re.match(r'([0-9a-f]{4}): .*?(linkw|TRAP (\S+)|; (JT\[\d+\] -> \S+)|jsr 0x([0-9a-f]+)|bsrw 0x([0-9a-f]+))',l)
        if not m: continue
        if m.group(2)=='linkw':
            flush(); cur=m.group(1)+(('['+jt+']') if jt else ''); items=[]; jt=''
        elif m.group(3): items.append(m.group(3))
        elif m.group(4): items.append(m.group(4).split('-> ')[1])
        elif m.group(5) or m.group(6): items.append('L'+(m.group(5) or m.group(6)))
    flush()
    print('\n'.join(out))
