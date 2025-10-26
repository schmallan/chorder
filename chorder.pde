void setup(){
    size(500,500);background(#16161d);
    fullScreen();
}

int goal = 1;
int right = 0;
int wrong = 0;
int thresh = 5;
int hthresh = 3*thresh;
String msg = "";
int pn = 0;
int cn = 0;
int rr = 0;
int rt = 30;
String binds = " gyuk";
String order = "-aesiphloydfwgmqubtck.,vr^<jnxz ";
boolean[] fingersDown = new boolean[5];
boolean guide = true;
void draw(){
    
    if (key('d')) msg = "";
    int i = 0;
    for (char c : binds.toCharArray()){
        fingersDown[i] = key(c);
        i++;
    }
   background(#16161d);
    stroke(255);
    strokeWeight(5);
    int n = 0;
    i = 0;
    for (boolean b : fingersDown){
        if (b) n+=pow(2,i); 
        i++;
    }
    cn++;
    if (pn!=n) cn = 0;
    strokeWeight(2);
    for (i=0;i<4;i++){
        int wc = 255;
        stroke(255); if(i==n%4) {wc=#FF0000; stroke(wc);}

        fill(0,0,0,0); if(i%2==1) fill(wc);
        ellipse(600+i*40,150,10,20);
        
        fill(0,0,0,0); if(i/2==1) fill(wc);
        ellipse(612+i*40,150,10,20);
    }
    for (i=0;i<8;i++){
        int wc = 255;
        stroke(255); if(i==n/4) {wc=#0000FF; stroke(wc);}

        int of = -3;
        int o2 = 2;
        fill(0,0,0,0); if(i%2==1) fill(wc);
        ellipse(765+of,190+o2+i*40,10,20);
        fill(0,0,0,0); if(i/2%2==1) fill(wc);
        ellipse(777+of,190+o2+i*40,10,20);
        fill(0,0,0,0); if(i/4==1) fill(wc);
        ellipse(789+of,190+o2+i*40,10,20);
        
        
    }
    for (i = 0; i<32; i++){
        int j = i%4;
        int k = i/4;
        fill(100);
        textSize(20);
        if (n==i){
            fill(255);
            textSize(30);
        }
        text(order.charAt(i),600+j*40,200+k*40);
    }
    

    if ((cn==thresh || cn>hthresh) & n!=0){
        if (n==goal){
            right++;
            rr = 1;
            rt=5;
        } else {
            wrong++;
            rr = -1;
            rt=5;
        }
        goal = 1+(int)(Math.random()*31);

        int ml = msg.length();
        if (cn>hthresh) cn = thresh+1;
        if (n==25 & ml>0){
            char tc = msg.charAt(msg.length()-1);
            tc += 'A'-'a';
            msg= msg.substring(0,msg.length()-1)+tc;
        } else if (n==26){
            if (ml>0) msg = msg.substring(0,msg.length()-1);
        } else {
        msg+=order.charAt(n);
        }
    }
    textSize(30);
    text(order.charAt(n),300,50);
    text(n,400,50);
    text(msg+"|",500,50);

    
    fill(#FF0000);
    stroke(#FF0000);
        
    line(150,279,203,413);
    if (fingersDown[0]) ellipse(150,278,50,50);line(233,126,255,269);

    if (fingersDown[1])ellipse(233,124,50,50);
    fill(#0000FF);
    stroke(#0000FF);line(291,94,296,263);
    line(411,169,365,289);line(357,117,331,257);
    if (fingersDown[2])ellipse(291,93,50,50);
    if (fingersDown[3])ellipse(359,115,50,50);
    if (fingersDown[4])ellipse(411,167,50,50);
    pn=n;

    textSize(50);
    fill(255);
    text(right+"-"+wrong,300,800);

    noStroke();
    if (rt>0){
        rt--;
        if (rr!=0){
        if (rr>0){
            fill(#005500);
        } else {
            fill(#550000);

        }
        ellipse(310,490,100,100);
        }
    }

    fill(255);
    text(order.charAt(goal),300,500);

    int wc = 255;
    int fg=goal;
        stroke(255); stroke(wc);
if (guide){
        for (i = 4; i>=0; i--){
            fill(0,0,0,0); 
            if(fg-pow(2,i)>=0){ fill(wc); fg-=pow(2,i);}
            ellipse(300+12*i,550,10,20);
        }
    }
}

int f = -1;
int pmx = 0;
int pmy = 0;
void mousePressed(){

}

HashMap<Character,Boolean> keysDown = new HashMap();
void keyPressed(){
    keysDown.put(key,true);

    if (key=='s'){
        guide = !guide;
    }
}
void keyReleased(){
    keysDown.put(key,false);
}
boolean key(char k){
    Boolean kd = keysDown.get(k);
    if (kd==null){
        keysDown.put(k,false);
        return false;
    }
    return kd;
}