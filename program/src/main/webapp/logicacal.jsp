<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ultimate Logical Calculator</title>

<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
background:linear-gradient(135deg,#e3f2fd,#ffffff);
display:flex;
justify-content:center;
align-items:center;
min-height:100vh;
padding:15px;
}

/* MAIN CARD */
.container{
width:100%;
max-width:600px;
background:#ffffff;
padding:35px;
border-radius:20px;
box-shadow:0 20px 40px rgba(0,0,0,0.08);
border:1px solid #e3f2fd;
transition:0.3s;
}

.container:hover{
box-shadow:0 25px 50px rgba(33,150,243,0.15);
}

h2{
text-align:center;
margin-bottom:25px;
color:#1565c0;
font-weight:600;
letter-spacing:1px;
}

/* INPUT */
input{
width:100%;
padding:13px;
margin:10px 0;
border-radius:10px;
border:1px solid #bbdefb;
font-size:15px;
background:#f9fcff;
transition:0.3s;
}

input:focus{
outline:none;
border-color:#2196f3;
box-shadow:0 0 8px rgba(33,150,243,0.2);
background:#fff;
}

/* BUTTON GRID */
.buttons{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(120px,1fr));
gap:12px;
margin-top:20px;
}

/* BUTTON */
button{
padding:10px;
border:none;
border-radius:10px;
background:linear-gradient(135deg,#2196f3,#1e88e5);
color:#fff;
font-weight:600;
cursor:pointer;
transition:0.3s;
box-shadow:0 6px 15px rgba(33,150,243,0.25);
}

button:hover{
background:linear-gradient(135deg,#1e88e5,#1565c0);
transform:translateY(-3px);
box-shadow:0 10px 20px rgba(33,150,243,0.35);
}

/* RESULT BOX */
.result{
margin-top:25px;
padding:18px;
border-radius:15px;
background:#f1f8ff;
border-left:5px solid #2196f3;
color:#0d47a1;
font-weight:600;
line-height:1.6;
}

/* CODE BOX */
.code{
margin-top:12px;
padding:12px;
border-radius:10px;
background:#e3f2fd;
color:#0d47a1;
font-family:monospace;
font-size:13px;
overflow-x:auto;
border:1px solid #bbdefb;
}

/* 320px RESPONSIVE */
@media(max-width:320px){

.container{
padding:20px;
border-radius:15px;
}

h2{
font-size:18px;
}

input{
font-size:13px;
padding:10px;
}

.buttons{
grid-template-columns:1fr 1fr;
gap:8px;
}

button{
font-size:11px;
padding:8px;
border-radius:8px;
}

.result{
font-size:13px;
padding:12px;
}

.code{
font-size:11px;
padding:8px;
}

}
</style>
</head>
<body>

<div class="container">
<h2>Ultimate Logical Calculator</h2>

<form method="get">
<input type="text" name="n1" placeholder="Enter Number or Character" required>
<input type="number" name="n2" placeholder="Enter Second Number (If Required)">

<div class="buttons">
<button name="btn" value="prime">Prime</button>
<button name="btn" value="armstrong">Armstrong</button>
<button name="btn" value="evenodd">Odd/Even</button>
<button name="btn" value="posneg">Pos/Neg</button>
<button name="btn" value="table">Table</button>
<button name="btn" value="ascii">ASCII</button>
<button name="btn" value="alphabet">Alphabet</button>
<button name="btn" value="digitcount">Digit Count</button>
<button name="btn" value="square">Square</button>
<button name="btn" value="cube">Cube</button>
<button name="btn" value="power">Power</button>
</div>
</form>

<%
try{
String btn=request.getParameter("btn");
String v1=request.getParameter("n1");
String v2=request.getParameter("n2");

if(btn!=null && v1!=null){

out.println("<div class='result'>");

/* PRIME */
if(btn.equals("prime")){
int a=Integer.parseInt(v1);
boolean prime=true;
if(a<=1) prime=false;
for(int i=2;i<=Math.sqrt(a);i++){
if(a%i==0){prime=false;break;}
}
out.println(prime?"Prime Number":"Not Prime Number");
out.println("<div class='code'>for(i=2;i<=√a;i++)</div>");
}

/* ARMSTRONG */
else if(btn.equals("armstrong")){
int a=Integer.parseInt(v1);
int temp=a,sum=0,r;
while(temp>0){
r=temp%10;
sum+=r*r*r;
temp/=10;
}
out.println(sum==a?"Armstrong Number":"Not Armstrong Number");
out.println("<div class='code'>while(temp>0)</div>");
}

/* ODD EVEN */
else if(btn.equals("evenodd")){
int a=Integer.parseInt(v1);
out.println(a%2==0?"Even Number":"Odd Number");
out.println("<div class='code'>a%2</div>");
}

/* POS NEG */
else if(btn.equals("posneg")){
int a=Integer.parseInt(v1);
if(a>0) out.println("Positive");
else if(a<0) out.println("Negative");
else out.println("Zero");
out.println("<div class='code'>if(a>0)</div>");
}

/* TABLE */
else if(btn.equals("table")){
int a=Integer.parseInt(v1);
for(int i=1;i<=10;i++){
out.println(a+" x "+i+" = "+(a*i)+"<br>");
}
out.println("<div class='code'>for(i=1;i<=10;i++)</div>");
}

/* ASCII */
else if(btn.equals("ascii")){
if(v1.matches("[a-zA-Z]")){
char ch=v1.charAt(0);
out.println("ASCII Value : "+(int)ch);
out.println("<div class='code'>(int)ch</div>");
}
else if(v1.matches("\\d+")){
int num=Integer.parseInt(v1);
out.println("Character : "+(char)num);
out.println("<div class='code'>(char)num</div>");
}
else{
out.println("Enter single letter or number only.");
}
}

/* ALPHABET */
else if(btn.equals("alphabet")){
if(v1.matches("\\d+")){
int a=Integer.parseInt(v1);
if(a>=1 && a<=26){
out.println("Alphabet : "+(char)(a+64));
out.println("<div class='code'>(char)(a+64)</div>");
}else{
out.println("Enter 1 to 26 only.");
}
}else{
out.println("Number required.");
}
}

/* DIGIT COUNT */
else if(btn.equals("digitcount")){
if(v1.matches("\\d+")){
int num=Integer.parseInt(v1);
int sum=0;

while(num>0){
int r=num%10;
sum=sum+r;
num=num/10;
}

out.println("Digit Sum : "+sum);
out.println("<div class='code'>while(num>0){ r=num%10; sum+=r; num/=10; }</div>");
}else{
out.println("Numbers only allowed.");
}
}

/* SQUARE */
else if(btn.equals("square")){
int a=Integer.parseInt(v1);
out.println("Square : "+(a*a));
out.println("<div class='code'>a*a</div>");
}

/* CUBE */
else if(btn.equals("cube")){
int a=Integer.parseInt(v1);
out.println("Cube : "+(a*a*a));
out.println("<div class='code'>a*a*a</div>");
}

/* POWER */
else if(btn.equals("power")){
if(v2==null || v2.trim().equals("")){
out.println("Second number required.");
}else{
int a=Integer.parseInt(v1);
int b=Integer.parseInt(v2);
out.println("Power : "+Math.pow(a,b));
out.println("<div class='code'>Math.pow(a,b)</div>");
}
}

out.println("</div>");
}
}
catch(Exception e){
out.println("<div class='result'>Invalid Input</div>");
}
%>

</div>
</body>
</html>