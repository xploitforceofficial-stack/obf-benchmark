--[[
    Protected by CEPHIA Obfuscator
    Engine: CEPHIA VM Protect (ISA)
    Version: 1.0
]]

local EFHE,fzJA={},{}
for bbS=0,(2653-2638) do
    for wcE=0,(71*80-5665) do
        local zjj,sD,OX,uzE=0,1,bbS,wcE
        for _=1,0x4 do
            local fBbQ,zdi=OX%(160*79-12638),uzE%(53*64-3390)
            if fBbQ~=zdi then zjj=zjj+sD end
            OX,uzE,sD=(OX-fBbQ)/0x2,(uzE-zdi)/(5260-5258),sD*0x2
        end
        EFHE[bbS*(89*33-2921)+wcE]=zjj
        fzJA[bbS*(75*5-359)+wcE]=(bbS+wcE-zjj)/(147*97-14257)
    end
end
local km=_ENV or _G
local wqpt=0x5f
local XfL=(187*79-14553)
local function ddaN(lzy)
    local mE=""
    for uUod=1,#lzy do mE=mE..string.char(lzy[uUod]-0x3a) end
    return mE
end
local xQS=km[ddaN({173,174,172,163,168,161})]
local mBzR=xQS[ddaN({156,179,174,159})]
local YmX=xQS[ddaN({157,162,155,172})]
local foUA=km[ddaN({167,155,174,162})]
local QI=foUA[ddaN({160,166,169,169,172})]
local function qfB(ClVj,kZ)
    local JZTv,nfvV=0,1
    for _=1,0x8 do
        JZTv=JZTv+EFHE[(ClVj%0x10)*(2637-2621)+kZ%0x10]*nfvV
        ClVj,kZ,nfvV=QI(ClVj/(8127-8111)),QI(kZ/(118*85-10014)),nfvV*(3831-3815)
    end
    return JZTv
end
local function iD(lzy)
    local mE={}
    local USl=(wqpt+XfL)%(153*24-3416)
    for uUod=1,#lzy do
        local pa=mBzR(lzy,uUod)
        mE[uUod]=YmX(qfB(pa,USl)%(6025-5769))
        USl=(USl+pa+uUod+(144*16-2302))%0x100
    end
    return km[ddaN({174,155,156,166,159})][ddaN({157,169,168,157,155,174})](mE)
end
local BhV={}
BhV[1]=km[iD("H\242\014\230\021\240")]
BhV[2]=km[iD("V\245\249\227")]
BhV[3]=km[iD("O\236\031\205\017")]
BhV[4]=km[iD("T\225")]
BhV[5]=km[iD("_\248\251\236\236")]
local gx=BhV[1][iD("Y\238\253\238")]
local XDmC=BhV[1][iD("X\254\249\228")]
local KNz=BhV[2][iD("X\243\228\026")]
local weW=BhV[3][iD("X\249\253\246\240\252")]
local gZY={ gx,XDmC,QI,weW }
local UGB=km[iD("O\226\029\224\022\250\255\208")]
local ws=km[iD("H\227\001\022\236\246")]
local TQI=km[iD("K\232\028\228\243")]
local Rc=BhV[3][iD("N\226\002\024\244\249")] or km[iD("N\226\002\024\244\249")]
local xms=km[iD("^\238\252\224\007")]
local JZld=km[iD("K\234\022\254\250")]
local cvGh=km[iD("O\244\245\026")]
local YO=BhV[5]
local wzH=BhV[4]
local qC=wzH and wzH[iD("X\250\251\247\250")]
local biaT=qC and qC() or 0
local function XA(ClVj)
    if ClVj>=0 then ClVj=QI(ClVj) else ClVj=KNz(ClVj) end
    ClVj=ClVj%4294967296
    if ClVj>=2147483648 then ClVj=ClVj-4294967296 end
    return ClVj
end
local function HXBn(ClVj,kZ)
    ClVj,kZ=XA(ClVj)%4294967296,XA(kZ)%4294967296
    local JZTv,nfvV=0,1
    for _=1,(4399-4391) do
        JZTv=JZTv+fzJA[(ClVj%(58*53-3058))*(77*53-4065)+kZ%(99*97-9587)]*nfvV
        ClVj,kZ,nfvV=QI(ClVj/0x10),QI(kZ/(71*16-1120)),nfvV*(394-378)
    end
    return XA(JZTv)
end
local function IQR(ClVj,kZ)
    ClVj,kZ=XA(ClVj)%4294967296,XA(kZ)%4294967296
    return XA(ClVj+kZ-HXBn(ClVj,kZ))
end
local function Ram(ClVj,kZ)
    return XA(qfB(XA(ClVj)%4294967296,XA(kZ)%4294967296))
end
local function TPSJ(ClVj)
    local kvE=XA(ClVj)
    return -kvE-1
end
local function Ma(ClVj,kZ)
    local Nww=XA(ClVj)%4294967296
    local EHz=XA(kZ)%0x20
    if EHz==0 then return XA(Nww) end
    return XA((Nww%(2^(0x20-EHz)))*(2^EHz))
end
local function me(ClVj,kZ)
    local EHz=XA(kZ)%(1493-1461)
    return QI(XA(ClVj)/(2^EHz))
end
local FbRd={}
for Gj=0,(88*52-4321) do
    local tLu=Gj
    for _=1,0x8 do
        if tLu%(7*20-138)==1 then tLu=qfB((1327281539+2661010845),QI(tLu/0x2)) else tLu=QI(tLu/(145*36-5218)) end
    end
    FbRd[Gj+1]=tLu
end
local function jDT(pa,kZ)
    return qfB(FbRd[qfB(pa,kZ)%(386-130)+1],QI(pa/(1885-1629)))
end
local function YaBq(lzy)
    return FbRd[(lzy+0xae)%0x100+1]%(6339-6083)
end
local function omW(lzy,nfvV)
    local kvE,EHz=0,0
    while true do
        local kZ=gx(lzy,nfvV)
        nfvV=nfvV+1
        kvE=kvE+(kZ%(6854-6726))*(2^EHz)
        if kZ<0x80 then break end
        EHz=EHz+(121*90-10883)
    end
    return QI(kvE),nfvV
end
local function Err(lzy,nfvV)
    local kvE,EHz=0,0
    while true do
        local kZ=(gx(lzy,nfvV)-YaBq(nfvV-1))%(9459-9203)
        nfvV=nfvV+1
        kvE=kvE+(kZ%0x80)*(2^EHz)
        if kZ<0x80 then break end
        EHz=EHz+(147*61-8960)
    end
    return QI(kvE),nfvV
end
local function haD(lzy,nfvV,fJS,VBru,jj)
    local mE,uUod,USl,pa,FKWY,WTd={},0,0,0,"",0x7c0069
    while true do
        local JWKG=WTd
        if JWKG==0x234dec then
            mE[uUod+1]=XDmC(qfB(pa,USl)%(1823-1567))
            WTd=0x107d59
        elseif JWKG==0x7c0069 and JWKG~=vmqv then
            mE={}
            uUod=0
            USl=(0xae+(24*84-1875)+(jj or 0))%0x100
            WTd=0x63c872
        elseif JWKG==0x2177a2 and (((biaT%251)*((biaT%251)+1))%2)==0 then
            local VxR=(USl*(477-460)+(24*84-1875))%0x100
            local wd=qfB(VxR,(180*76-13487)%(162*75-11894))
            if wd~=wd then break end
            WTd=0x6cf1b8
        elseif JWKG==0x6a08ee then
            pa=gx(lzy,nfvV+uUod)
            WTd=0x234dec
        elseif JWKG==0x6cf1b8 then
            FKWY=weW(mE)
            break
        elseif JWKG==0x107d59 and (((biaT%241)*((biaT%241)+1))%2)==0 then
            USl=(USl+pa+uUod+1)%(9530-9274)
            uUod=uUod+1
            if uUod<fJS then WTd=0x6a08ee else WTd=0x6cf1b8 end
        elseif JWKG==0x63c872 and (((biaT%239)*((biaT%239)+1))%2)==0 then
            USl=(USl+VBru*(180*76-13487))%(1531-1275)
            if uUod<fJS then WTd=0x6a08ee else WTd=0x6cf1b8 end
        elseif JWKG==0x6775af then
            local VxR=(fJS+VBru)%0xfb
            if ((VxR*(VxR+1))%2)~=0 then break end
            WTd=0x63c872
        else break end
    end
    return FKWY
end
local ep={}
local ic={}
local IPzI=km
local vblH,Jd,qxq,fKnY,Yyyc,mBF,Vq,WHU,GnP,TlzM
local vmqv=0x3eb4c2
Yyyc={}
local function xU(VBru)
    local dmqN=vblH[VBru]
    return haD(mBF,dmqN[1],dmqN[2],dmqN[3],Vq)
end
local function FFQ(...)
    return {[ep]=true,n=ws('#',...),...}
end
local aQgB
aQgB=function(eyXI,YMHG,...)
    local IQ=Yyyc[eyXI]
    local YxON=IQ.c
    local tzM=IQ.e
    local lVS,Yle={},{}
    if YMHG then for Qy,JX in TQI(YMHG) do lVS[Qy]=JX end end
    local EqA=FFQ(...)
    for Cqw=1,#IQ.p do
        local JX
        if Cqw<=EqA.n then JX=EqA[Cqw] end
        lVS[IQ.p[Cqw]]={[1]=JX}
    end
    local gX=EqA.n-#IQ.p
    if gX<0 then gX=0 end
    local qkrP={[ep]=true,n=gX}
    for Cqw=1,gX do qkrP[Cqw]=EqA[#IQ.p+Cqw] end
    local PRD
    local vJKM=0
    local yO,ecY={},0
    local lfP=0x3e2a34
    local zVcG=IQ.d
    local function oYU(xKyJ)
        local Qy=xKyJ[1]
        if Qy==0 then
            local dmqN=qxq[xKyJ[2]]
            if dmqN[1]==1 then return xU(dmqN[2]) end
            return dmqN[2]
        elseif Qy==1 then
            local Htub=lVS[xKyJ[2]]
            if Htub~=nil then return Htub[1] end
        elseif Qy==2 then return Yle[xKyJ[2]]
        elseif Qy==3 then
            local zb=xU(fKnY[xKyJ[2]])
            local JX=ic[zb]
            if JX==nil then JX=IPzI[zb] end
            return JX
        else return xKyJ[2] end
    end
    local function nG(xKyJ,JX)
        local Qy=xKyJ[1]
        if Qy==1 then
            local Htub=lVS[xKyJ[2]]
            if Htub~=nil then Htub[1]=JX else lVS[xKyJ[2]]={[1]=JX} end
        elseif Qy==2 then Yle[xKyJ[2]]=JX
        elseif Qy==3 then ic[xU(fKnY[xKyJ[2]])]=JX end
    end
    local ZT={
        [0x418170]=function()
            local JX=oYU(PRD[(7205-7201)])
            nG(PRD[(9199-9197)],oYU(PRD[(2030-2027)])(JX))
        end,
        [0x7d3237]=function()
            nG(PRD[0x2],oYU(PRD[(9*45-402)]))
        end,
        [0x5bde25]=function()
            local uAz,bh={},0
                    for Cqw=1,#PRD[0x4] do
                        local JX=oYU(PRD[(132*52-6860)][Cqw])
                        if Cqw==#PRD[(6266-6262)] and cvGh(JX)=="table" and JX[ep] then
                            for vZrQ=1,JX.n do bh=bh+1 uAz[bh]=JX[vZrQ] end
                        else
                            bh=bh+1 uAz[bh]=JX
                        end
                    end
            nG(PRD[(72*21-1510)],FFQ(oYU(PRD[(3750-3747)])(Rc(uAz,1,bh))))
        end,
        [0x2fd437]=function()
            nG(PRD[(7175-7173)],{})
        end,
        [0x23d430]=function()
            xms(0)
        end,
        [0x277ee7]=function()
            local PWQ=oYU(PRD[(7584-7582)])
            local bx=oYU(PRD[0x3])
            local wPHU=oYU(PRD[(8095-8091)])
            if cvGh(wPHU)=="table" and wPHU[ep] then
                for Cqw=1,wPHU.n do PWQ[bx+Cqw-1]=wPHU[Cqw] end
            else PWQ[bx]=wPHU end
        end,
        [0x24b53f]=function()
            local UMf=oYU(PRD[(150*81-12148)])
            local wPHU=FFQ(UMf[1](UMf[2],UMf[3]))
            UMf[3]=wPHU[1]
            nG(PRD[(88-84)],wPHU[1]~=nil)
            local Ad=PRD[(211*87-18354)]
            if wPHU[1]~=nil then
                for Cqw=1,#Ad do nG(Ad[Cqw],wPHU[Cqw]) end
            else
                for Cqw=1,#Ad do nG(Ad[Cqw],nil) end
            end
        end,
        [0x723606]=function()
            oYU(PRD[(9643-9641)])[oYU(PRD[(1810-1807)])]=oYU(PRD[(2250-2246)])
        end,
        [0x54f912]=function()
            local flCb={}
            for Qy,JX in TQI(lVS) do flCb[Qy]=JX end
            nG(PRD[(1781-1779)],function(...) return aQgB(PRD[(88*7-613)][2],flCb,...) end)
        end,
        [0x63b598]=function()
            if oYU(PRD[0x2]) then tzM=PRD[(2271-2268)] else tzM=PRD[0x4] end
        end
    }
    while true do
        local PX=lfP
        if PX~=0x3e2a34 and PX~=0x1ea0f4 then PX=PX-zVcG end
        local Ri=ZT[PX]
        if Ri then Ri()
        else
            if PX<0x3ff560 then
                if PX<0x25a539 then
                    if PX<0x1e8365 then
                        if PX<0x12157d then
                            if PX==0x101d01 then
                                nG(PRD[0x2],qkrP[1])
                            else break end
                        else
                            if PX==0x12157d and (((GnP%229)*((GnP%229)+1))%2)==0 then
                                local Glj=PRD[0x3]
                                local zlSK=oYU(PRD[(203*55-11161)])
                                if Glj==1 then nG(PRD[(1878-1876)],-zlSK)
                                elseif Glj==0 then nG(PRD[(207*97-20077)],#zlSK)
                                elseif Glj==3 then nG(PRD[0x2],TPSJ(zlSK))
                                elseif Glj==2 then nG(PRD[0x2],not zlSK)
                                else xms(0) end
                            else break end
                        end
                    else
                        if PX<0x1ea0f4 then
                            if (((GnP%191)+(WHU%191))%2)==0 and PX==0x1e8365 then
                                local Koz=PRD[(205*33-6763)]
                                for Cqw=1,#Koz do lVS[Koz[Cqw][2]]={} end
                            else break end
                        else
                            if PX<0x1fa30f then
                                if PX==0x1ea0f4 and (((GnP%239)*((GnP%239)+1))%2)==0 then
                                    if Yyyc[2].c[63][2]~=38 or Yyyc[1].c[35][1]~=5127304 or Yyyc[2].c[96][1]~=8206681 or Yyyc[3].c[12][1]~=8200912 or Yyyc[1].c[37][3]~=1 or Yyyc[1].c[31][3]~=89 or Yyyc[2].c[97][4]~=45 or Yyyc[1].c[32][1]~=8205896 then break end
                                    if BhV[1][iD("Y\238\253\238")]~=gZY[1] or BhV[1][iD("X\254\249\228")]~=gZY[2] or BhV[2][iD("]\247\249\251\231")]~=gZY[3] or BhV[3][iD("X\249\253\246\240\252")]~=gZY[4] then break end
                                    if YO and YO[iD("\092\255\233\227\027\249\252")] then local dKS=YO[iD("\092\255\233\227\027\249\252")]() if dKS~=nil then break end end
                                    lfP=PRD[1]
                                else break end
                            else
                                if PX==0x1fa30f and (((GnP%229)*((GnP%229)+1))%2)==0 then
                                    tzM=PRD[0x2]
                                else break end
                            end
                        end
                    end
                else
                    if PX<0x3db0d1 then
                        if PX<0x2ca1a7 then
                            if (((GnP%191)+(WHU%191))%2)==0 and PX==0x25a539 then
                                nG(PRD[(149*38-5660)],oYU(PRD[(5571-5568)])[oYU(PRD[(3119-3115)])])
                            else break end
                        else
                            if PX<0x383f11 then
                                if PX==0x2ca1a7 and (Vq==0) then
                                    local uAz,bh={},0
                                            for Cqw=1,#PRD[(3893-3889)] do
                                                local JX=oYU(PRD[(106*83-8794)][Cqw])
                                                if Cqw==#PRD[(34*71-2410)] and cvGh(JX)=="table" and JX[ep] then
                                                    for vZrQ=1,JX.n do bh=bh+1 uAz[bh]=JX[vZrQ] end
                                                else
                                                    bh=bh+1 uAz[bh]=JX
                                                end
                                            end
                                    nG(PRD[(9242-9240)],oYU(PRD[0x3])(Rc(uAz,1,bh)))
                                else break end
                            else
                                if (((GnP%197)+(WHU%197))%2)==0 and PX==0x383f11 then
                                    local JtO=(tzM+vJKM)%(8347-8096)
                                    local aCIU=(JtO*(JtO+1))%2
                                    if aCIU~=0 then break end
                                    lfP=0x3e2a34
                                else break end
                            end
                        end
                    else
                        if PX<0x3e2a34 then
                            if (((GnP%199)+(WHU%199))%2)==0 and PX==0x3db0d1 then
                                local uAz,bh={},0
                                        for Cqw=1,#PRD[(8444-8441)] do
                                            local JX=oYU(PRD[(127*49-6220)][Cqw])
                                            if Cqw==#PRD[(1076-1073)] and cvGh(JX)=="table" and JX[ep] then
                                                for vZrQ=1,JX.n do bh=bh+1 uAz[bh]=JX[vZrQ] end
                                            else
                                                bh=bh+1 uAz[bh]=JX
                                            end
                                        end
                                local Ad=PRD[(180*24-4318)]
                                for Cqw=1,#Ad do nG(Ad[Cqw],uAz[Cqw]) end
                            else break end
                        else
                            if PX<0x3e30a3 then
                                if PX==0x3e2a34 then
                                    PRD=YxON[tzM]
                                    tzM=tzM+1
                                    vJKM=vJKM+1
                                    if vJKM%0x200==0 then lfP=0x1ea0f4 else lfP=PRD[1] end
                                else break end
                            else
                                if PX==0x3e30a3 then
                                    local uAz,bh={},0
                                            for Cqw=1,#PRD[(75*90-6747)] do
                                                local JX=oYU(PRD[(5567-5564)][Cqw])
                                                if Cqw==#PRD[(142*87-12351)] and cvGh(JX)=="table" and JX[ep] then
                                                    for vZrQ=1,JX.n do bh=bh+1 uAz[bh]=JX[vZrQ] end
                                                else
                                                    bh=bh+1 uAz[bh]=JX
                                                end
                                            end
                                    local UMf={}
                                    UMf[1]=uAz[1] UMf[2]=uAz[2] UMf[3]=uAz[3]
                                    nG(PRD[(2500-2498)],UMf)
                                else break end
                            end
                        end
                    end
                end
            else
                if PX<0x62d0d2 then
                    if PX<0x4b76d2 then
                        if PX<0x46c99e then
                            if (((GnP%193)+(WHU%193))%2)==0 and PX==0x3ff560 then
                                local zlSK=oYU(PRD[0x3])
                                local jp=oYU(PRD[0x4])
                                local bVA=oYU(PRD[(2548-2543)])
                                if bVA==0 then xms(0) end
                                if bVA>0 then nG(PRD[(7583-7581)],zlSK<=jp) else nG(PRD[0x2],zlSK>=jp) end
                            else break end
                        else
                            if PX<0x4a790b then
                                if (((GnP%191)+(WHU%191))%2)==0 and PX==0x46c99e then
                                    local JtO=vJKM*0xd+0x7
                                    local aCIU=Yle[JtO%(8419-8403)] or 0
                                    Yle[JtO%0x8]=qfB(aCIU,WHU%(30*56-1424))
                                    lfP=0x3e2a34
                                else break end
                            else
                                if PX==0x4a790b and (((GnP%229)*((GnP%229)+1))%2)==0 then
                                    local JtO={}
                                    for aCIU=1,(87*82-7131) do JtO[aCIU]=(tzM+aCIU)*(8551-8546) end
                                    local aUS=JtO[1]
                                    if aUS~=aUS then xms(0) end
                                    lfP=0x3e2a34
                                else break end
                            end
                        end
                    else
                        if PX<0x4e3877 then
                            if PX==0x4b76d2 and (Vq==0) then
                                oYU(PRD[(87*16-1390)])[oYU(PRD[(3963-3960)])]=oYU(PRD[(2965-2961)])
                            else break end
                        else
                            if PX<0x50cbab then
                                if PX==0x4e3877 and (((GnP%241)*((GnP%241)+1))%2)==0 then
                                    local Glj=PRD[0x3]
                                    local zlSK=oYU(PRD[(4628-4624)])
                                    local jp=oYU(PRD[0x5])
                                    local bVA
                                    if Glj==14 then bVA=zlSK~=jp
                                    elseif Glj==13 then bVA=me(zlSK,jp)
                                    elseif Glj==3 then bVA=zlSK+jp
                                    elseif Glj==20 then bVA=zlSK%jp
                                    elseif Glj==2 then bVA=IQR(zlSK,jp)
                                    elseif Glj==4 then if zlSK then bVA=jp else bVA=zlSK end
                                    elseif Glj==15 then if zlSK then bVA=zlSK else bVA=jp end
                                    elseif Glj==9 then bVA=Ram(zlSK,jp)
                                    elseif Glj==11 then bVA=QI(zlSK/jp)
                                    elseif Glj==16 then bVA=zlSK^jp
                                    elseif Glj==17 then bVA=zlSK>jp
                                    elseif Glj==10 then bVA=zlSK>=jp
                                    elseif Glj==8 then bVA=zlSK..jp
                                    elseif Glj==1 then bVA=zlSK<=jp
                                    elseif Glj==12 then bVA=zlSK<jp
                                    elseif Glj==6 then bVA=zlSK*jp
                                    elseif Glj==7 then bVA=zlSK==jp
                                    elseif Glj==19 then bVA=zlSK/jp
                                    elseif Glj==5 then bVA=HXBn(zlSK,jp)
                                    elseif Glj==0 then bVA=zlSK-jp
                                    elseif Glj==18 then bVA=Ma(zlSK,jp)
                                    else xms(0) end
                                    nG(PRD[0x2],bVA)
                                else break end
                            else
                                if PX==0x50cbab and (((GnP%251)*((GnP%251)+1))%2)==0 then
                                    local JX=oYU(PRD[0x3])
                                    nG(PRD[0x2],JX)
                                    if cvGh(JX)=="table" and JX[ep] then
                                        local uAz,bh={},JX.n
                                        for Cqw=1,bh do uAz[Cqw]=JX[Cqw] end
                                        yO,ecY=uAz,bh
                                    else yO,ecY={ JX },1 end
                                    break
                                else break end
                            end
                        end
                    end
                else
                    if PX<0x79687e then
                        if PX<0x6f038f then
                            if PX==0x62d0d2 then
                                local JX=oYU(PRD[0x2])
                                yO,ecY={ JX },1
                                break
                            else break end
                        else
                            if PX<0x750553 then
                                if PX==0x6f038f and (Vq==0) then
                                    local JtO=vJKM*0xd+0x7
                                    local aCIU=Yle[JtO%(64*46-2928)] or 0
                                    Yle[JtO%0x8]=qfB(aCIU,WHU%(66*69-4298))
                                    lfP=0x3e2a34
                                else break end
                            else
                                if PX==0x750553 and (Vq==0) then
                                    local JX=oYU(PRD[0x4])
                                    nG(PRD[(9*90-808)],JX)
                                    nG(PRD[(8342-8339)],JX)
                                else break end
                            end
                        end
                    else
                        if PX<0x7d189d then
                            if PX==0x79687e and (Vq==0) then
                                nG(PRD[0x2],qkrP)
                            else break end
                        else
                            if PX<0x7fc457 then
                                if PX==0x7d189d and (((GnP%251)*((GnP%251)+1))%2)==0 then
                                    nG(PRD[(4241-4239)],oYU(PRD[(115*40-4597)]))
                                else break end
                            else
                                if PX==0x7fc457 then
                                    local uAz,bh={},0
                                            for Cqw=1,#PRD[0x2] do
                                                local JX=oYU(PRD[(208*25-5198)][Cqw])
                                                if Cqw==#PRD[(6378-6376)] and cvGh(JX)=="table" and JX[ep] then
                                                    for vZrQ=1,JX.n do bh=bh+1 uAz[bh]=JX[vZrQ] end
                                                else
                                                    bh=bh+1 uAz[bh]=JX
                                                end
                                            end
                                    yO,ecY=uAz,bh
                                    break
                                else break end
                            end
                        end
                    end
                end
            end
        end
    end
    return Rc(yO,1,ecY)
end
local jFu="\005\146\199\007\227\013\209Ta\171#_a\154X\238\013\190Y]-\141\176\138*\163a~\243\192{\249\143\004T\140\011\005\143`\248_\013\029V+ \092\149\1315\192\232}\151\021Uan\243{\196\170iSg\227\128\148\188y\193\212\138q|_\158\157\006\240\139\128\142\163BbZ\155Jj\149\132\246\198\1399\142{\1864\011\188\141\240o\143u\019\146a%\139\009V\182\023\011\237\015\173\000e4+n\1417\226\166\218\173O>G\011\028\156\167N\217u\148\027OZ\139x\192\222!\134\243\2511\010!\163\210\008.J\242\230\021\195\215\243@\026\030\174y$O9r\018\012\234(\186\092\175\141P34\158\155\192\151\152\135y\243\199y\156>b\029,\129\132\216\028v5?\127\222w\145\158\243h3\196\220q\147\171\027|6\011+\179\251\187WS\006\188b\207\201\203\163\167s \156\015\028\029\169B\213-\207y\019\154\231o\155\129\179\025<:f8I\207\008C\029y\175\146G\002\023@c\193\225\018;a\242\138z*\132\204\235l\024@,a\019\178\178\215\163W\163\154\139\006\008\000\004\199r\002\214h\226\213\127\166\246M\250&\195\245\031mu\143\202\162\187F\140\183\252.\135[\195\142\242\224\010\241\144d\187\092\205\1878\150\229\254\223\190\031\209\178\154C\1383P{e\209@\243nG]]\129\224\166x\171N\143\183F\148a\011\199\157\172\180\015\009(\150\1345\198U\172\228Lw=\141\138\133\189\1293\187\172\021\008\246\250[G|\216\218N\177g\018\2185E\155\225x\019\213\174\2426\198\015\203M\249G3zs\029\1869>3\252;\151\0184\175\0190\191\184=Db\182\025/\005\150\2110\205\092`\230\228\235\133v\138\193){\173qgL'+\238\008\201\151\030\172\1499\181\170\220\005[nU@D6\0275\127/i\166\014\031c\222q\000\188\015\250\168\020.Hq\219-n\138R\226\221T\187b7\248\020\157#\232\178\203\231!D,\167\174\145PZ\255\138\024U\128\211\171\151\167\031\015\232\001$\206\241\028\007\228\235?%\019\244\014\149k>\2241\245,\170\133\017\020;bj/\195.\212\206\142\237A\130PS!\249t\199\167m=\132\237\178\181\242]\206\1576\235\150\197\254\140\188P\008]\211e\182\201\183-\243+\253\234\250\166t\018\152\135+kf`\132\169\196\174\233\220U\238\026\010\015\152\138Q\011N\219\164e\027\216\205s<S4\178\167\232\232\214S\137\18037\201P\1592O\137\228\253\190d\092 C\131@\191J&\018\185\208,!\198\016\195\2526f\204\140\2210\165\130\021?\025\255\020Q\172\187+\013rH\003L\211\157\150\192z#\246\029\227uL\009\236\026\240\174\24449\174\141\019FC.8^\171\149\235\010\143?Z^\240\183\211\228\092\255Fa-T\253\186\151D\191\236\180\229\143\174\164\028\156F\214\205P\161\163\239\205Ho\0346\227a\190S\223\006\205/\137w\209\141U\149f.\210jF\247\242\172f\132\206\021\138V\243\158\188-\008\013Q\176\131\255W\199h\222\222\217\227\009\134\023\236\132\133\212U\019U\163\151 \252\164=\201m,\180\198\239Y/\006S\244\142\011\128\195f^\242\197esz';F\197\171\128l\232\006\031u\197e\138\207\146\001\173\163\159\016~\193\007\135\0023ia+df\010}\163^.UTC\030\137\006{\191u\245\131\2101\221.A\179n\205\150\208+\004\007\154\1757\252\222\224\163\241y\145\155\208+\020J\187\235\213)\029)-l{L\148\008\133\204\211J\004\024\005\013'\206\248\001\160;\131\164\015{\145UV\241\131\013\021\030\153\209\232\181\194\246@\129\164\233\197!:oi\004\222S~\150.\237\135\2333\007\008\216\228Dn\173\150\197?\014\149\034\023\141\092\238AE\009$\151%\0347\175h\011\215\134h\1800\233\183IgZQ\213\147\014\208\249\225\020\005\128\161\153SL\198a\1299\144\195\253\165\166\225\140KQ\027xrw\005\251\002\202\162\013\001\021\005\1693>'\000\200\186G$\172\185\237U\244\137\003\207\196\203\244&tV(\224J\011)zf\184g$X<\212\215O\174\138\212\177\129OqYj\138C\128\219\207\233\170)k\015\221\132\136|r\250\176\178*#\141\137\177\176\205;\176\188%C\004\001X\213\158\177\154\219^\140-\181\237\028NnE\252\177j.\241\252\137\182Z\209H\028\214\183-O*\211|\233\015n\245\143\147\129?\207\173_\004\202\223\252\224\199\209\250@\211\019\161\0113\164O\191\226\166\235@\188\239\149JW\199\220\213<.p\171\148Z\242k\247\146\203\204)&_\223Z\189\007\156L\248\024n\177\135\182\199\239\241\015\163{\127n\007\002%%\192\182\229k\204\181f\209;MT\143\248z\183l\210\224\186D\092\227H\227\017Y\182~\1608\248\215\153j\179{\220?QO\206<\018-N\209\168\020\136'S\141\191\236\014\237\011\151@g\2545\178K\0344\135\251\205\155\175I\255b\234\146o\176\190@,\027zI\140\133c\001.\1291\159\002\190\172+J\176A \196n\160\150\193\241\133\007~8\208\169'\178\000\025Sh\223o\012\011\255\185Z\130\245\153\235<\187\199\025\014Mf\202\2503\241%B\233\214\167Y\163\026\092\246\216hnt\137\176 \175\147\204\241!2\169\254\187\185\182R\161\143\148W\139\142>\155\012\202}\225\162]b\172q\166\000=\164\1406h\176B\245a\149'\188\015\1707hG\228\144\1771\255\129\011\255\142\186G\212\007\215d*{\251kA\013\157\211@\017Z\008W)\203\209\182\172\198\149\167RD\024\217g\170\011\150]T\145\215#\238\198\203\246\194@\025\236\168\143\244\001{\1526\181\162\231\154\004\239%M\026\205\197\189,\194\210IZJ\163\024\228\253\176fj\154P\155\003\131 \227\158&\026\253\177\007\240\190\245\162\172\144)\2558H\168\154\206DK\254\213d\016\226\236\205i\151\151\216x\196\020/\192}\030\239\252\138\198 \210\210\200`\141\211\236H\029\156\186\207\188\006J\233\224\192W\005(\148\144\034\250\150dB\010\234\209\159\176>O\214\203\239\128\0242\236\235R\027\196\176\171\187\190\218\177\150B\144\159\195\135zQ\145\252\034$\206\023\216\129U$\198\207\193Ta,\1981p\147\173e\190\172<`\252\240\254A\131\228\026pQ\187\2181\255\203\204\008\227\01238?\028\180\243v$\174\009\177\239\177z\165\000 7<N\192m\166\181C\218(\013"
local WSf={21,18,12,13,6,17,8,2,7,1,10,23,5,26,19,0,14,22,24,20,16,4,15,25,11,9,3}
local HF={0xbbe6f9,0xbbcd5f,0x50ca3f,0x8ced39,0x6b5669,0x9a92e7,0x6459fb,0x8a2b94,0x6e88f9,0xb0eac8,0x6633a9,0x93add4,0x4ed1c3,0xb81d40,0x7c6593,0x5d3827,0x7ce565,0x636a01,0x7eaa22,0x5e57d1,0xa26a5a,0xbe7919,0x6288f2,0xb3ba15,0x8f806d,0xa18594,0x803632}
local rxN={[21]={0x1a3,0x1a3},[18]={(6874-6455),(156*89-13465)},[12]={(106*57-5831),(12*82-565),(67*61-3668)},[13]={(6970-6551),(5*70+69),0x1a3,(164*95-15479)},[6]={(62*50-2681),(2601-2182),(5*52+47)},[17]={(35*80-2381),(204*68-13453),(10285-9978)},[8]={(120*93-10741),0x1a3,0x1a3},[2]={(104*9-517),(6710-6291),(91*52-4313)},[7]={(3782-3363)},[1]={0x1a3,(10091-9672),(7717-7298)},[10]={(182*38-6497),0x1a3,0x1a3},[23]={0x1a3,0x1a3},[5]={(5445-5026)},[26]={0x1a3},[19]={(5309-5002),(5982-5675)},[0]={0x133},[14]={(108*97-10057),(9814-9507)},[22]={(208*33-6557),(195*71-13426),(66*77-4663)},[24]={(174*26-4105),0x1a3,0x1a3,(142*64-8669)},[20]={(86*36-2573)},[16]={(179*2+61),(7681-7158),(6666-6143)},[4]={0x133},[15]={},[25]={(5633-5214),(190*45-8131),0x1a3},[11]={(73*23-1260),(8728-8309)},[9]={0x1a3},[3]={(5260-4841),(42*3+293),0x1a3}}
local kdJ={[2]=0,[4]=1,[0]=2,[3]=3,[1]=4}
local WyO={}
local BAM,zAsw,wZx,ietK,ylql,Qd,lg,Wtf,wQQn,ElgE
local pUIU,UWf,ydH,GzE,Fxap,fyYl,QYWX,Pj,Bm,kt
BAM=0x3feab9
while true do
    local QT=BAM
    if QT==0x560f9b and (((biaT%239)*((biaT%239)+1))%2)==0 then
        for Cqw=1,(81*63-5076) do WyO[WSf[Cqw]]=HF[Cqw]-TlzM end
        BAM=0x4dbccf
    elseif QT==0x152736 and QT~=vmqv then
        if GzE<ydH then
            Fxap,ylql=omW(mBF,ylql)
            Yyyc[GzE+1]={p={},e=1,c={},d=((GzE+1)*(4349-3564))%0x1fff+0x100}
            fyYl=0
            BAM=0x1b2925
        else BAM=0x64f28b end
    elseif QT==0x4dbccf then
        ylql=1
        lg,ylql=omW(mBF,ylql)
        vblH={}
        Jd={}
        Wtf=0
        BAM=0x3b9628
    elseif QT==0x779403 then
        local ST=Bm[kt]
        if ST==(139*19-2222) then
            local XWJE=kdJ[gx(mBF,ylql)]
            ylql=ylql+1
            local aK
            aK,ylql=Err(mBF,ylql)
            if XWJE==0 or XWJE==3 or XWJE==4 then aK=aK+1 end
            Pj[#Pj+1]={ XWJE,aK }
        elseif ST==0x133 then
            local XPFO
            XPFO,ylql=omW(mBF,ylql)
            local zZgB={}
            for Cqw=1,XPFO do
                local XWJE=kdJ[gx(mBF,ylql)]
                ylql=ylql+1
                local aK
                aK,ylql=Err(mBF,ylql)
                if XWJE==0 or XWJE==3 or XWJE==4 then aK=aK+1 end
                zZgB[Cqw]={ XWJE,aK }
            end
            Pj[#Pj+1]=zZgB
        elseif ST==0xd3 or ST==0x65 then
            Pj[#Pj+1]=gx(mBF,ylql)
            ylql=ylql+1
        else
            local Qx
            Qx,ylql=omW(mBF,ylql)
            Pj[#Pj+1]=((Qx-(191*79+40690))*49479)%65537+1
        end
        kt=kt+1
        if kt>#Bm then
            local zq=Yyyc[GzE+1]
            zq.c[#zq.c+1]=Pj
            QYWX=QYWX+1
            BAM=0x1dc3e2
        else BAM=0x779403 end
    elseif QT==0x4c7227 and (((biaT%251)*((biaT%251)+1))%2)==0 then
        local zq=Yyyc[GzE+1]
        local gpju
        gpju,ylql=omW(mBF,ylql)
        zq.e=gpju+1
        local XPFO
        XPFO,ylql=omW(mBF,ylql)
        zq.n=XPFO
        QYWX=0
        BAM=0x1dc3e2
    elseif QT==0x1b2925 then
        local zq=Yyyc[GzE+1]
        if fyYl<Fxap then
            local aK
            aK,ylql=Err(mBF,ylql)
            zq.p[fyYl+1]=aK
            fyYl=fyYl+1
            BAM=0x1b2925
        else BAM=0x4c7227 end
    elseif QT==0x3b9628 and QT~=vmqv then
        if Wtf<lg then
            local RNVR
            RNVR,ylql=omW(mBF,ylql)
            vblH[Wtf+1]={ ylql,RNVR,Wtf }
            ylql=ylql+RNVR
            Wtf=Wtf+1
            BAM=0x3b9628
        else BAM=0x3e0f39 end
    elseif QT==0x64f28b then
        jFu=nil
        Qd=nil
        WSf=nil
        HF=nil
        rxN=nil
        kdJ=nil
        WyO=nil
        aQgB(1,nil,...)
        break
    elseif QT==0x3feab9 then
        WHU=0
        for Cqw=0,0x3 do WHU=WHU+gx(jFu,1+Cqw)*(256^Cqw) end
        ylql=5
        zAsw,ylql=omW(jFu,ylql)
        wZx=ylql
        ietK=2595427988
        BAM=0x4d03bc
    elseif QT==0x3e0f39 then
        wQQn,ylql=omW(mBF,ylql)
        qxq={}
        ElgE=0
        BAM=0x374b06
    elseif QT==0x126e49 then
        GnP=qfB(GnP,4294967295)
        Vq=GnP-WHU
        if YO and YO[iD("\092\255\233\227\027\249\252")] then local dKS=YO[iD("\092\255\233\227\027\249\252")]() if dKS~=nil then Vq=Vq+(151*7-1050) end end
        if qC and qC()-biaT>10 then Vq=Vq+0x11 end
        ic["\073\052\056\049\054\052\057"]=GnP
        ic["\073\050\057\056\049\056\049"]=WHU
        TlzM=vmqv+Vq
        BAM=0x560f9b
    elseif QT==0x6e1cb5 and QT~=vmqv then
        local WrRS=vZrQ+(9460-9309)-1
        if WrRS>zAsw then WrRS=zAsw end
        for Cqw=vZrQ,WrRS do
            local cEyV=gx(jFu,wZx+Cqw-1)
            local mBzR=qfB(cEyV,ietK%(1616-1360))
            Qd[Cqw]=XDmC(mBzR)
            ietK=jDT(ietK,cEyV)
            GnP=jDT(GnP,mBzR)
        end
        vZrQ=WrRS+1
        if vZrQ<=zAsw then BAM=0x6e1cb5 else mBF=weW(Qd) BAM=0x126e49 end
    elseif QT==0x2654e3 then
        pUIU,ylql=omW(mBF,ylql)
        fKnY={}
        UWf=0
        ydH,ylql=omW(mBF,ylql)
        GzE=0
        BAM=0x583ccd
    elseif QT==0x1dc3e2 and QT~=vmqv then
        local zq=Yyyc[GzE+1]
        if QYWX<zq.n then
            local cC=gx(mBF,ylql)
            ylql=ylql+1
            local cl=qfB(cC,((207-103)+(GzE+1)*(6281-6052))%0x100)%(24*25-344)
            Pj={ WyO[cl]+zq.d }
            Bm=rxN[cl]
            if Bm==nil then break end
            kt=1
            BAM=0x779403
        else
            GzE=GzE+1
            BAM=0x152736
        end
    elseif QT==0x583ccd then
        if UWf<pUIU then
            local ODN
            ODN,ylql=omW(mBF,ylql)
            fKnY[UWf+1]=ODN+1
            UWf=UWf+1
            BAM=0x583ccd
        else BAM=0x152736 end
    elseif QT==0x374b06 and (((biaT%229)*((biaT%229)+1))%2)==0 then
        if ElgE<wQQn then
            local cU=gx(mBF,ylql)
            ylql=ylql+1
            if cU==3 then
                local ODN
                ODN,ylql=omW(mBF,ylql)
                local fu=xU(ODN+1)
                if fu=="\037\037\110\097\110" then qxq[ElgE+1]={ 0,0/0 }
                elseif fu=="\037\037\105\110\102" then qxq[ElgE+1]={ 0,1/0 }
                elseif fu=="\037\037\045\105\110\102" then qxq[ElgE+1]={ 0,-1/0 }
                else qxq[ElgE+1]={ 0,UGB(fu) } end
            elseif cU==4 then
                local ODN
                ODN,ylql=omW(mBF,ylql)
                qxq[ElgE+1]={ 1,ODN+1 }
            elseif cU==1 then qxq[ElgE+1]={ 0,true }
            elseif cU==2 then qxq[ElgE+1]={ 0,false }
            else qxq[ElgE+1]={ 0,nil } end
            ElgE=ElgE+1
            BAM=0x374b06
        else BAM=0x2654e3 end
    elseif QT==0x4d03bc then
        for Cqw=0,(6*23-135) do ietK=jDT(ietK,QI(WHU/(256^Cqw))%(418-162)) end
        GnP=4294967295
        vZrQ=1
        Qd={}
        BAM=0x6e1cb5
    else break end
end
