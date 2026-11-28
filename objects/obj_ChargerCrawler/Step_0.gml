event_inherited();

//turn around when you reach the limits
if Xstart == 0 { Xstart = x };

if Xstart != 0 {  Xwent =  abs(Xstart - x); }

if Xwent == Xlimit { Xstart = 0; face *= -1; Xwent = 0 };



//Move everyframe 
x += xspd*face;