import re,sys
K={0:'A',1:'S',2:'D',3:'F',4:'H',5:'G',6:'Z',7:'X',8:'C',9:'V',11:'B',12:'Q',13:'W',14:'E',15:'R',16:'Y',17:'T',18:'1',19:'2',20:'3',21:'4',22:'6',23:'5',24:'=',25:'9',26:'7',27:'-',28:'8',29:'0',30:']',31:'O',32:'U',33:'[',34:'I',35:'P',36:'Return',37:'L',38:'J',39:"'",40:'K',41:';',42:'\\',43:',',44:'/',45:'N',46:'M',47:'.',48:'Tab',49:'Space',50:'`',51:'Delete',52:'Enter',53:'Esc',55:'Cmd',56:'Shift',57:'Caps',58:'Option',59:'Control',65:'KP.',66:'Right(Plus)/KP*?',67:'KP*',69:'KP+',70:'Left(Plus)',71:'Clear',72:'Down(Plus)',75:'KP/',76:'KPEnter',77:'Up(Plus)',78:'KP-',81:'KP=',82:'KP0',83:'KP1',84:'KP2',85:'KP3',86:'KP4',87:'KP5',88:'KP6',89:'KP7',91:'KP8',92:'KP9',123:'Left',124:'Right',125:'Down',126:'Up'}
f,s,e,base=sys.argv[1],int(sys.argv[2],16),int(sys.argv[3],16),int(sys.argv[4])
lines=[l for l in open(f) if re.match(r'[0-9a-f]{4}:',l) and s<=int(l[:4],16)<e]
pend=None
for l in lines:
    m=re.search(r'pea %fp@\((-\d+)\)',l)
    if m: off=int(m.group(1)); 
    m2=re.search(r'movel #(\d+),%sp@-',l)
    if m2: bit=int(m2.group(1))
    if 'cmpib' in l and 'fp@(22)' in l or ('cmpib' in l and '%d0' in l): print(l.strip())
    if 'clrl %sp@-' in l: bit=0
    if '_BitTst' in l:
        byte=off-base+bit//8; kc=byte*8+7-(bit%8); pend=(l[:4],kc)
    m3=re.search(r'moveb #(-?\d+),%a1@',l)
    if m3 and pend:
        print(pend[0],'key',pend[1],K.get(pend[1],'?'),'-> param fp+%s ='%tgt,m3.group(1)); pend=None
    m4=re.search(r'moveal %fp@\((\d+)\),%a1',l)
    if m4: tgt=m4.group(1)
