<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>BazaarNest: Online shopping in India</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#f3f5f5;color:#14272b;font:14px/1.45 "Segoe UI",Arial,sans-serif}
button,input,select{font:inherit}button{cursor:pointer;border:0;border-radius:8px;padding:9px 16px;background:#e8505b;color:#fff;font-weight:600}
header{position:sticky;top:0;z-index:2;display:flex;flex-wrap:wrap;gap:14px;align-items:center;padding:12px 4%;background:#0f4c5c;color:#fff}
.logo{font-size:24px;font-weight:800}
#q{flex:1;min-width:220px;padding:10px 14px;border:0;border-radius:8px}
.deps{display:flex;gap:10px;overflow-x:auto;padding:12px 4%;background:#fff}
.deps button{background:none;color:#14272b;min-width:95px}.deps span{display:block;font-size:30px}.deps .on{background:#dcefef}
main{padding:16px 4%}
.banner{border-radius:14px;padding:38px 6%;color:#fff;min-height:170px}.banner h1{margin:0;font-size:clamp(24px,4vw,42px)}
.shop{display:grid;grid-template-columns:200px 1fr;gap:16px;margin-top:16px;align-items:start}
.box{background:#fff;border-radius:12px;padding:16px}.box label{display:block;margin:6px 0}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(190px,1fr));gap:14px;margin-top:12px}
.card{border:1px solid #dde5e5;border-radius:12px;padding:12px;display:flex;flex-direction:column;gap:6px}
.pic{display:grid;place-items:center;height:140px;font-size:72px;background:#eef6f6;color:inherit;border-radius:8px}
.pic{width:100%;height:200px;padding:0;overflow:hidden}.pic img{width:100%;height:100%;object-fit:cover}
.rate{background:#0f766e;color:#fff;border-radius:5px;padding:1px 7px;font-size:12px}
.price{font-size:19px;font-weight:700}del{color:#777;font-size:13px}.off{color:#c2343f;font-weight:600}
dialog{border:0;border-radius:14px;width:min(420px,92vw);padding:22px}dialog::backdrop{background:#0008}
dialog input{width:100%;padding:9px;margin:5px 0;border:1px solid #bbb;border-radius:8px}
.line{display:flex;justify-content:space-between;align-items:center;gap:8px;margin:8px 0}
.plain{background:#e5ecec;color:#14272b}
footer{padding:24px;text-align:center;background:#0f4c5c;color:#fff}
@media(max-width:700px){.shop{grid-template-columns:1fr}}
</style>
</head>
<body>
<header><span class="logo">BazaarNest</span><input id="q" type="search" placeholder="Search electronics, fashion, home and more" aria-label="Search"><button id="open">🛒 Cart (<span id="count">0</span>)</button></header>
<nav class="deps" id="deps"></nav>
<main>
<section class="banner" id="banner"></section>
<div class="shop">
<aside class="box"><h3>Filters</h3>
<label>Maximum price<select id="max"><option value="999999">Any</option><option value="500">₹500</option><option value="2000">₹2,000</option><option value="20000">₹20,000</option></select></label>
<label><input type="checkbox" id="top"> Rated 4.3 and up</label>
<label>Sort by<select id="sort"><option value="">Featured</option><option value="1">Price: low to high</option><option value="-1">Price: high to low</option></select></label>
</aside>
<section class="box"><h2 id="title"></h2><div class="grid" id="grid"></div></section>
</div>
</main>
<footer>© 2026 BazaarNest. Demo store: no real orders or payments.</footer>
<dialog id="box"></dialog>

<script>
// Strings are joined with + because JSP treats dollar-brace text as its own expressions.
var D=[["All","🛍️"],["Electronics","💻"],["Fashion","👕"],["Accessories","⌚"],["Home","🏠"]];
function img(id,name){return '<img src="https://images.unsplash.com/photo-'+id+'?auto=format&fit=crop&w=600&q=80" alt="'+name+'">'}
// name, department, price, MRP, rating, icon, description
var P=[
["Wireless headphones","Electronics",1799,2999,4.2,"1505740420928-5e560c06d30e","Over-ear headphones with soft cushions."],
["Thin laptop, 16 GB RAM","Electronics",52990,64990,4.5,"1517336714731-489689fd1ca8","Light laptop for study and work."],
["Camera","Electronics",8999,11999,4.3,"1516035069371-29a1b244cc32","Compact camera for everyday photos."],
["Everyday clothing","Fashion",699,1199,4.3,"1490481651871-ab68de25d43d","Comfortable everyday wear."],
["Running shoes","Fashion",1499,2499,4.0,"1542291026-7eec264c27ff","Cushioned sole for daily runs."],
["Smartwatch","Accessories",2999,4999,4.4,"1523275335684-37898b6baf30","Simple smartwatch with a light strap."],
["Ceramic table set","Home",1299,1899,4.6,"1578749556568-bc2c40e68b61","Plates and bowls for daily dining."],
["Desk lamp","Home",899,1299,4.4,"1507473885765-e6ed057f782c","Warm light for your desk."]];
var B=[["Get 70% off your first order","Welcome offer for new shoppers","#0f766e"],["Tech week","Headphones from ₹1,799","#5b3a8c"],["Refresh your home","Plates, bowls and lamps","#a8432f"]];
var dep="All",cart={},slide=0;
function $(id){return document.getElementById(id)}
function rs(n){return "₹"+n.toLocaleString("en-IN")}
function price(p){return '<div><span class="price">'+rs(p[2])+'</span> <del>'+rs(p[3])+'</del> <span class="off">'+Math.round((1-p[2]/p[3])*100)+'% off</span></div>'}
function render(){
 $("deps").innerHTML=D.map(function(d){return '<button data-dep="'+d[0]+'" class="'+(d[0]===dep?"on":"")+'"><span>'+d[1]+'</span>'+d[0]+'</button>'}).join("");
 var q=$("q").value.toLowerCase(),s=+$("sort").value;
 var list=P.map(function(p,i){return i}).filter(function(i){var p=P[i];return (dep==="All"||p[1]===dep)&&(p[0]+p[1]).toLowerCase().indexOf(q)>-1&&p[2]<=+$("max").value&&(!$("top").checked||p[4]>=4.3)});
 if(s)list.sort(function(a,b){return s*(P[a][2]-P[b][2])});
 $("title").textContent=(dep==="All"?"All products":dep)+" ("+list.length+")";
 $("grid").innerHTML=list.map(function(i){var p=P[i];return '<article class="card"><button class="pic" data-view="'+i+'" aria-label="View '+p[0]+'">'+img(p[5],p[0])+'</button><b>'+p[0]+'</b><div><span class="rate">'+p[4]+' ★</span></div>'+price(p)+'<button data-add="'+i+'">Add to cart</button></article>'}).join("")||"<p>No products found. Try another search or filter.</p>";
}
function count(){var n=0;for(var k in cart)n+=cart[k];$("count").textContent=n}
function show(html){$("box").innerHTML=html+'<button class="plain" data-close="1">Close</button>';if(!$("box").open)$("box").showModal()}
function showCart(){
 var total=0,h="<h2>Your cart</h2>";
 for(var i in cart){total+=P[i][2]*cart[i];h+='<div class="line"><span>'+P[i][0]+'<br>'+rs(P[i][2])+'</span><span><button class="plain" data-less="'+i+'" aria-label="Remove one">−</button> '+cart[i]+' <button class="plain" data-add="'+i+'" data-stay="1" aria-label="Add one">+</button></span></div>'}
 show(h+(total?"<h3>Total: "+rs(total)+'</h3><button data-checkout="1">Checkout</button> ':"<p>Your cart is empty.</p>"));
}
function banner(){var b=B[slide++%B.length];$("banner").style.background=b[2];$("banner").innerHTML="<h1>"+b[0]+"</h1><p>"+b[1]+"</p>"}
document.addEventListener("click",function(e){
 var t=e.target.closest("button");if(!t)return;var a=t.dataset;
 if(a.dep){dep=a.dep;render()}
 if(a.add){cart[a.add]=(cart[a.add]||0)+1;count();if(a.stay)showCart();else t.textContent="Added ✓"}
 if(a.less){if(!--cart[a.less])delete cart[a.less];count();showCart()}
 if(a.view){var p=P[a.view];show('<div class="pic">'+img(p[5],p[0])+'</div><h2>'+p[0]+'</h2><p>'+p[6]+'</p>'+price(p)+'<p><button data-add="'+a.view+'">Add to cart</button></p>')}
 if(t.id==="open")showCart();
 if(a.close)$("box").close();
 if(a.checkout)show('<h2>Delivery details (demo)</h2><p>Use sample details only.</p><form id="order"><input required placeholder="Name"><input required placeholder="Address"><input required pattern="[0-9]{6}" placeholder="6-digit PIN code"><button>Place demo order</button></form><br>');
});
document.addEventListener("submit",function(e){if(e.target.id==="order"){e.preventDefault();cart={};count();show("<h2>Demo order placed</h2><p>Nothing was charged or shipped.</p>")}});
["q","max","top","sort"].forEach(function(id){$(id).addEventListener("input",render)});
render();banner();setInterval(banner,4000);
</script>
</body>
</html>
