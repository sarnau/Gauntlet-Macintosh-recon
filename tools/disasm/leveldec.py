# Decoder for Gauntlet (Mac) "Level Data" records, re-implemented from CODE9:04e8/0ef4 (B&W)
import sys,collections
D=open(sys.argv[1],'rb').read()
DIRS=[(0,-1),(1,-1),(1,0),(1,1),(0,1),(-1,1),(-1,0),(-1,-1)]  # from StuffHex table 1,9,8,C,4,6,2,3 (1=up,8=right,4=down,2=left)
MODE={0:'.',1:'%',2:'=',4:'|',5:'D',6:'D',7:'#'}  # pen: 1->cell57,2->cell12,4->cell16,5/6->cell41,7->cell22(wall)
OBJ={19:'T',20:'F',21:'f',22:'P',23:'P',24:'A',31:'K',47:'8',48:'<',51:'(',54:'E',55:'4',56:'8',63:'@'}
def objch(c):
    if c==0: return ' '  # PlaceObjectCode clears the cell
    if c in OBJ: return OBJ[c]
    if 32<=c<=46: return 'G'
    if 64<=c<=104: return 'm'
    return '?'
def decode(rec):
    g=[[' ']*32 for _ in range(32)]
    N=rec[3]; end=N+4
    x=y=0; mode=0; i=4
    hi=lambda v:v&0xE0
    while i<end:
        a,b,c,d=(rec[i:i+4]+b'\0\0\0\0')[:4]; rem=end-i
        if rem==1: pair=False
        elif rem==2: pair=hi(a)==hi(b)
        elif rem==3: pair= hi(a)==hi(b) and hi(a)!=hi(c)
        else: pair=(hi(a)==hi(b)==hi(c)==hi(d)) or (hi(a)==hi(b) and hi(a)!=hi(c))
        if pair:
            x=a&31; y=b&31; mode=a>>5   # WallStream_Goto: first byte (with pen) is x, second is y (map is column-major)
            if mode: g[y][x]=MODE.get(mode,'?')
            i+=2
        else:
            dx,dy=DIRS[a>>5]
            for _ in range((a&31)+1):
                y=(y+DIRS[a>>5][1])%32; x=(x+DIRS[a>>5][0])%32
                if mode: g[y][x]=MODE.get(mode,'?')
            i+=1
    start=rec[0]+(256 if rec[2]&0x80 else 0)
    i=end; r=c=0; objs=collections.Counter()
    def place(code):
        nonlocal r,c
        if g[r][c]==' ' or True: g[r][c]=objch(code)
        objs[code]+=1
        c=(c+1)%32
        if c==0: r=(r+1)%32
    while i<start:
        a=rec[i]; b=rec[i+1] if i+1<len(rec) else 0
        if start-i==1: place(a); i+=1
        elif a&0x80:
            p=r*32+c+(a&0x7f)+1; c=p%32; r=(p//32)%32; i+=1
        elif b&0x80: place(a); i+=1
        else:
            if b>=19: place(a); i+=1
            else:
                for _ in range(b+2): place(a)
                i+=2
    for cc in range(32): g[0][cc]='#'  # LoadLevel: top row always wall
    if not rec[1]&0x80:
        for rr in range(1,31): g[rr][0]='#'  # left column unless byte 1 bit 7
    return g,objs,start
if __name__=='__main__':
    tot=collections.Counter(); bad=0
    for L in range(len(D)//512):
        rec=D[L*512:(L+1)*512]
        g,o,start=decode(rec); tot+=o
        if L+1 in map(int,sys.argv[2:]):
            print('record',L+1,'hdr',rec[:4].hex(),'objstart',start)
            for row in g: print(''.join(row))
    print('records',len(D)//512); print(sorted(tot.items()))
