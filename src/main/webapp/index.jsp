<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>NexusShop: Online shopping</title>
<style>
:root{--top:#2b1650;--sub:#432a72;--buy:#ffc83d;--link:#0b6e75;--bg:#e9ebf0;--card:#fff;--ink:#17151d;--mute:#62606b;--line:#d9d8e0}
.dark{--bg:#121117;--card:#1e1c26;--ink:#f1f0f5;--mute:#aaa7b5;--line:#373444;--link:#63c9d0}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--ink);font:14px/1.45 Arial,Helvetica,sans-serif}
button,input,select{font:inherit}button{cursor:pointer}a{color:inherit;text-decoration:none}img{display:block;width:100%;object-fit:cover}
.top,.sub{display:flex;align-items:center;gap:16px;padding:10px 18px;background:var(--top);color:#fff;flex-wrap:wrap}
.sub{background:var(--sub);padding:6px 18px}
.logo{font-size:24px;font-weight:bold}.logo b{color:var(--buy)}
.search{flex:1;min-width:240px;display:flex;height:42px}
.search select,.search input{border:0;padding:0 10px}.search select{border-radius:6px 0 0 6px;background:#eee;color:#222}.search input{flex:1;min-width:0}
.search button{border:0;background:var(--buy);color:#222;padding:0 20px;border-radius:0 6px 6px 0;font-weight:bold}
.nav{background:none;border:1px solid transparent;color:#fff;padding:5px 8px;text-align:left;border-radius:4px}.nav:hover{border-color:#fff}
.hero{min-height:300px;padding:45px 6%;color:#fff;background:linear-gradient(90deg,#1d0f38ee,#1d0f3833),url("https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1600&q=80") center/cover}
.hero{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:24px;padding-bottom:80px}.hero .art{width:min(100%,320px);height:auto;border-radius:8px}
.hero h1{font-size:clamp(30px,5vw,52px);margin:0 0 8px}
.wrap{max-width:1400px;margin:auto;padding:16px}
.tiles{display:grid;grid-template-columns:repeat(auto-fit,minmax(230px,1fr));gap:16px;margin-top:-60px;position:relative}
.box{background:var(--card);padding:16px;border-radius:6px}.box h2{margin:0 0 10px;font-size:19px}
.tiles img{height:170px;margin-bottom:10px}
.link{color:var(--link);background:none;border:0;padding:0}
.shop{display:grid;grid-template-columns:200px 1fr;gap:16px;margin:16px 0;align-items:start}
aside label{display:block;margin:6px 0}aside h3{font-size:14px;margin:14px 0 4px}
.bar{display:flex;justify-content:space-between;gap:10px;flex-wrap:wrap;margin-bottom:12px}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(200px,1fr));gap:12px}
.item{border:1px solid var(--line);border-radius:6px;overflow:hidden;display:flex;flex-direction:column}.item img{height:200px}
.info{padding:10px;display:flex;flex-direction:column;gap:5px;flex:1}
.stars{color:#c77700}.price{font-size:23px}.mute{color:var(--mute);font-size:12px}
.buy{background:var(--buy);color:#222;border:0;border-radius:20px;padding:9px 16px;font-weight:bold;margin-top:auto}
.deal{display:flex;gap:20px;flex-wrap:wrap;align-items:center;margin-bottom:16px}.deal>*{flex:1;min-width:260px}.deal img{height:260px}
#cart{position:fixed;top:0;right:0;bottom:0;width:min(340px,100%);background:var(--card);box-shadow:-5px 0 25px #0006;padding:18px;overflow:auto;z-index:9}
.row{display:flex;justify-content:space-between;gap:10px;border-bottom:1px solid var(--line);padding:9px 0}
footer{background:var(--top);color:#fff;text-align:center;padding:22px}
[hidden]{display:none!important}
@media(max-width:700px){.shop{grid-template-columns:1fr}.tiles{margin-top:0}}
</style>
</head>
<body>
<header>
<div class="top">
<a class="logo" href="#">Nexus<b>Shop</b></a>
<form class="search" id="searchForm"><select id="dept" aria-label="Department"><option>All</option><option>Fashion</option><option>Tech</option><option>Accessories</option><option>Home</option></select><input id="q" type="search" placeholder="Search NexusShop" aria-label="Search"><button>Search</button></form>
<button class="nav" id="theme">Dark mode</button>
<button class="nav" id="wishBtn">Wishlist (<span id="wishCount">0</span>)</button>
<button class="nav" id="cartBtn">🛒 Cart (<span id="count">0</span>)</button>
</div>
<nav class="sub"><button class="nav" data-dept="All">☰ All</button><button class="nav" data-dept="Fashion">Fashion</button><button class="nav" data-dept="Tech">Electronics</button><button class="nav" data-dept="Home">Home</button><button class="nav" data-dept="Accessories">Accessories</button><a class="nav" href="#deal">Today’s deal</a></nav>
</header>

<section class="hero"><div><h1>Get 70% off your first order</h1><p>Limited-time welcome offer for new NexusShop shoppers.</p><a href="#products"><button class="buy">Shop now</button></a></div><img class="art" src="Nataraja_s_Fiery_Temple_Dance.png" alt="Shiva as Nataraja, dancing"></section>

<main class="wrap">
<div class="tiles" id="tiles"></div>

<div class="shop" id="products">
<aside class="box">
<h3>Customer rating</h3><label><input type="checkbox" id="top48"> 4.8 and up</label>
<h3>Price</h3><label><input type="radio" name="max" value="9999" checked> Any price</label><label><input type="radio" name="max" value="60"> Up to $60</label><label><input type="radio" name="max" value="100"> Up to $100</label>
<p class="mute">Free delivery over $50<br>30-day returns<br>Secure checkout</p>
</aside>
<section class="box">
<div class="bar"><h2 id="heading">Results</h2><select id="sort" aria-label="Sort"><option value="">Featured</option><option value="low">Price: low to high</option><option value="high">Price: high to low</option></select></div>
<div class="grid" id="grid"></div>
</section>
</div>

<section class="box deal" id="deal"><img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=900&q=80" alt="Laptop on a desk"><div><h2>Today’s deal: premium laptop</h2><p class="price">$999 <del class="mute">$1,199</del></p><p>Ends in <b id="timer"></b></p><button class="buy" data-add="9">Add to cart</button></div></section>

<section class="box"><h2>Customer reviews</h2>
<p><span class="stars">★★★★★</span> <b>Olivia Bennett:</b> Beautifully curated products and a really smooth shopping experience.</p>
<p><span class="stars">★★★★★</span> <b>James Wilson:</b> The quality exceeded my expectations and everything arrived quickly.</p>
<p><span class="stars">★★★★★</span> <b>Sophia Carter:</b> Easy to find what I needed, with helpful service.</p>
<form id="news"><input type="email" required placeholder="Your email address" aria-label="Email"> <button class="buy">Subscribe</button> <span id="msg" role="status"></span></form>
</section>
</main>

<div id="cart" hidden><button class="link" id="close">Close ✕</button><h2>Your cart</h2><div id="lines"></div></div>
<footer>© 2026 NexusShop · hello@nexusshop.example</footer>

<script>
// Plain string joining on purpose: JSP would treat dollar-brace templates as its own expressions.
var U="https://images.unsplash.com/photo-",S="?auto=format&fit=crop&w=600&q=80";
var P=[
[1,"Everyday Leather Tote","Fashion",89,119,4.9,128,"1548036328-c9fa89d128fa"],
[2,"Studio Wireless Headphones","Tech",149,189,4.8,96,"1505740420928-5e560c06d30e"],
[3,"Minimal Ceramic Table Set","Home",54,69,4.7,74,"1578749556568-bc2c40e68b61"],
[4,"Classic Everyday Sneakers","Fashion",78,99,4.9,211,"1542291026-7eec264c27ff"],
[5,"Sculpted Desk Lamp","Home",64,82,4.6,58,"1507473885765-e6ed057f782c"],
[6,"Modern Timepiece","Accessories",125,159,4.8,87,"1523275335684-37898b6baf30"],
[7,"Compact Instant Camera","Tech",99,129,4.7,103,"1516035069371-29a1b244cc32"],
[8,"Soft Knit Weekend Throw","Home",48,65,4.9,142,"1600210492486-724fe5c67fb0"]];
var cart=[],wish=[],wishOnly=false;
function $(id){return document.getElementById(id)}
function render(){
 var q=$("q").value.toLowerCase(),d=$("dept").value,max=+document.querySelector("[name=max]:checked").value,s=$("sort").value;
 var list=P.filter(function(p){return (d==="All"||p[2]===d)&&p[1].toLowerCase().indexOf(q)>-1&&p[3]<=max&&(!$("top48").checked||p[5]>=4.8)&&(!wishOnly||wish.indexOf(p[0])>-1)});
 if(s)list.sort(function(a,b){return s==="low"?a[3]-b[3]:b[3]-a[3]});
 $("heading").textContent=(wishOnly?"Wishlist":"Results")+" ("+list.length+")";
 $("grid").innerHTML=list.map(function(p){return '<article class="item"><img src="'+U+p[7]+S+'" alt="'+p[1]+'"><div class="info"><b>'+p[1]+'</b><div><span class="stars">★ '+p[5]+'</span> <span class="mute">('+p[6]+')</span></div><div><span class="price">$'+p[3]+'</span> <del class="mute">$'+p[4]+'</del></div><button class="link" data-wish="'+p[0]+'">'+(wish.indexOf(p[0])>-1?"♥ Saved":"♡ Save")+'</button><button class="buy" data-add="'+p[0]+'">Add to cart</button></div></article>'}).join("")||"<p>No products match. Clear the search or change a filter.</p>";
}
function drawCart(){
 var total=0;
 $("lines").innerHTML=cart.map(function(id,i){var p=id===9?[9,"Premium Laptop","",999]:P[id-1];total+=p[3];return '<div class="row"><span>'+p[1]+'<br><b>$'+p[3]+'</b></span><button class="link" data-remove="'+i+'">Remove</button></div>'}).join("")+(cart.length?"<h3>Subtotal: $"+total+"</h3>":"<p>Your cart is empty.</p>");
 $("count").textContent=cart.length;
}
function pick(d){$("dept").value=d;$("q").value="";wishOnly=false;render();$("products").scrollIntoView()}
document.addEventListener("click",function(e){
 var t=e.target.closest("button");if(!t)return;var a=t.dataset;
 if(a.add){cart.push(+a.add);drawCart();$("cart").hidden=false}
 if(a.remove){cart.splice(+a.remove,1);drawCart()}
 if(a.wish){var i=wish.indexOf(+a.wish);if(i<0)wish.push(+a.wish);else wish.splice(i,1);$("wishCount").textContent=wish.length;render()}
 if(a.dept)pick(a.dept);
 if(t.id==="cartBtn")$("cart").hidden=false;
 if(t.id==="close")$("cart").hidden=true;
 if(t.id==="wishBtn"){wishOnly=!wishOnly;$("dept").value="All";$("q").value="";render();$("products").scrollIntoView()}
 if(t.id==="theme")t.textContent=document.body.classList.toggle("dark")?"Light mode":"Dark mode";
});
$("searchForm").onsubmit=function(e){e.preventDefault();wishOnly=false;render();$("products").scrollIntoView()};
["q","dept","sort","top48"].forEach(function(id){$(id).addEventListener("input",render)});
document.querySelectorAll("[name=max]").forEach(function(r){r.onchange=render});
$("news").onsubmit=function(e){e.preventDefault();$("msg").textContent="You’re subscribed.";e.target.reset()};
$("tiles").innerHTML=[["Fashion",0],["Tech",1],["Home",2],["Accessories",5]].map(function(c){return '<div class="box"><h2>'+c[0]+'</h2><img src="'+U+P[c[1]][7]+S+'" alt=""><button class="link" data-dept="'+c[0]+'">See more</button></div>'}).join("");
var left=86400;function tick(){$("timer").textContent=[left/3600,left%3600/60,left%60].map(function(n){return ("0"+Math.floor(n)).slice(-2)}).join(":");if(left)left--}
tick();setInterval(tick,1000);render();drawCart();
</script>
</body>
</html>
