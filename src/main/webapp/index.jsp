<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%-- 导航栏 --%>
    <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
<!DOCTYPE html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>A special cat store</title>
    <%-- 主样式 --%>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main1.css">
</head>
<body>
    
    <%--主体 --%>
    <div class="shell">
        <div class="title">
            <h2>A special cat store</h2>
        </div>
        
        <div class="slide">
            <div class="top"><i class="iconfont icon-arrow-up">
                <div class="box"></div>
            </i></div>
            
            <div class="buttons">
                <div class="botton one">
                    <div class="line"></div>
                    <span>ON</span>
                </div>
                <div class="botton two">
                    <div class="line"></div>
                    <span>OFF</span>
                </div>
            </div>
            
            <div class="bottoms"><i class="iconfont icon-arrow-down">
                <div class="box"></div>
            </i></div>
        </div>
         
        <div class="main">
            <h2>CATSTORE</h2>
            <div class="circle"></div>
            <div class="catstore">
            
            </div>
        </div>
      
        <div class="content">
            <h3>欢迎光临</h3>
            <span>欢迎来到猫咪专卖店！
            <br>这里是每一位猫奴的梦想乐园<br>无论是可爱的猫咪玩具、舒适的床铺，还是营养丰富的食品，我们都有<br>
            快来为您的猫咪挑选一份专属礼物吧</span>
        </div>
        
    </div>

 <jsp:include page="/common/footer.jsp" />
    
    <!-- 引入JQuery -->
   <script src="https://code.jquery.com/jquery-1.12.4.js" 
   integrity="sha256-Qw82+bXyGq6MydymqBxNPYTaUXXq7c8v3CwiYwLLNXU=" 
   crossorigin="anonymous"></script>
   
   <script>
        document.onmousewheel = function() {
            // 滚轮上滚的时候触发
            if (event.wheelDelta > 0) {
                $('.title h2').css({ 
                    left: "50%", 
                    width: "560px", 
                    fontSize: "32px" 
                });
                
                $('.shell').css({
                    "background-color": "#F5DD2B",
                    "color": "#000"
                });
                
                $('.one').css({
                    "width": "11px",
                    "height": "11px",
                    "background": "#F5DD2B",
                    "border": "7px solid #000000"
                });
                
                $('.two').css({
                    "width": "18px",
                    "height": "18px",
                    "background": "#000"
                });
                
                $('.one .line').css({ "opacity": "1" });
                $('.two .line').css({ "opacity": "0" });
                $('.two span').css({ "opacity": "0" });
                $('.one span').css({ "opacity": "1" });
                $('nav a').css({ "color": "#000" });
                $('nav .ss').css({ "borderBottomColor": "#000" });
                
                $('.circle').css({
                    "border": "19px solid #000",
                    "left": "0",
                    "boxShadow": "0px 0px 30px 16px rgba(0, 0, 0, 0.25) inset, 0px 0px 30px 20px rgba(0, 0, 0, 0.25)"
                });
                
                $('.catstore').css({
                	  "left": "-140px",  // 恢复位置
                      "width": "400px",  // 恢复尺寸
                      "height": "auto",
                      "top": "0px",
                      "opacity": "1"     // 恢复透明度
                });
                
                $('.main h2').css({
                    "left": "-40px",
                    "fontSize": "180px",
                    "letterSpacing": "0.065em",
                    "color": "#F5DD2B"
                });
                
                $('.main h2').text('CATSTORE');
                $('.content').css({ "opacity": "0", "top": "260px" });
            }
            
            // 滚轮下滚的时候触发
            if (event.wheelDelta < 0) {
                $('.title h2').css({ 
                    "left": "50%", 
                    "width": "400px", 
                    "fontSize": "24px" 
                });
                
                $('.shell').css({
                    "backgroundColor": "#000",
                    "color": "#FFF"
                });
                
                $('.two').css({
                    "width": "11px",
                    "height": "11px",
                    "backgroundColor": "#000",
                    "border": "7px solid #F5DD2B"
                });
                
                $('.one').css({
                    "width": "18px",
                    "height": "18px",
                    "backgroundColor": "#F5DD2B"
                });
                
                $('.two .line').css({ "opacity": "1" });
                $('.two span').css({ "opacity": "1" });
                $('.one span').css({ "opacity": "0" });
                $('nav a').css({ "color": "#fff" });
                $('nav .ss').css({ "borderBottomColor": "#fff" });
                
                $('.circle').css({
                    "border": "15px solid #fff",
                    "left": "-200px",
                    "boxShadow": "0px 0px 30px 20px rgba(255, 255, 255, 0.25) inset, 0px 0px 40px 30px rgba(255,255,255,0.25)"
                });
                
                $('.catstore').css({
                    "left": "610px",
                    "width": "200px",
                    "height": "100px",
                    "top": "320px"
                });
                
                $('.main h2').css({
                    "left": "-175px",
                    "fontSize": "130px",
                    "letterSpacing": "16px",
                    "color": "#fff"
                });
                
                $('.main h2').text('HELLO');
                $('.content').css({
                    "opacity": "1",
                    "top": "160px"
                });
            }
        };
    </script>
</body>
</html>