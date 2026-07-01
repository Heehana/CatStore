<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪商店注册</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/register.css">
  
   
</head>
<body>
     <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
    
    <!-- 猫咪主题顶部 -->
    <div class="cat-header">
        <h1>猫咪商店注册</h1>
        <p>喵~ 欢迎来到我们可爱的猫咪世界！</p>
    </div>
    
    <!-- 主要部分 -->
    <div class="form-container">
        <div class="cat-icon">
            <i class="fas fa-cat"></i>
        </div>
        
        <div class="form-intro">
            <h1>下载注册</h1>
            <p>喵~ 在购物前，请先完成注册！成为会员后，可以享受专属猫咪商店会员福利。</p>
        </div>
        
        <div class="cat-fact">
            你知道吗？猫咪的呼噜声频率在25到150赫兹之间，这种声音有助于治愈骨骼和软组织。
        </div>
        
        <form class="register-form">
            <div class="form-group">
                <label for="email"><i class="fas fa-envelope"></i> 邮箱地址</label>
                <input type="email" id="email" name="email" class="form-control" required placeholder="请输入您的邮箱">
            </div>
            
            <div class="form-group">
                <label for="firstName"><i class="fas fa-user"></i> 名字</label>
                <input type="text" id="firstName" name="firstName" class="form-control" required placeholder="您的名字">
            </div>
            
            <div class="form-group">
                <label for="lastName"><i class="fas fa-heart"></i> 姓氏</label>
                <input type="text" id="lastName" name="lastName" class="form-control" required placeholder="您的姓氏">
            </div>
            
            <button type="submit" class="btn-cat">
                <i class="fas fa-paw"></i> 立即注册
            </button>
        </form>
        
        <div class="cat-features">
            <div class="cat-feature">
                <i class="fas fa-headphones"></i>
                <div class="feature-title">猫咪伙伴</div>
            </div>
            <div class="cat-feature">
                <i class="fas fa-video"></i>
                <div class="feature-title">猫咪用品</div>
            </div>
            <div class="cat-feature">
                <i class="fas fa-gift"></i>
                <div class="feature-title">会员礼物</div>
            </div>
            <div class="cat-feature">
                <i class="fas fa-users"></i>
                <div class="feature-title">喵友社区</div>
            </div>
        </div>
    </div>
    

    
    <!-- 漂浮的爪印 -->
    <div class="cat-paw" style="top: 100px; left: 5%; animation-delay: 0s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 200px; left: 15%; animation-delay: 1s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 400px; left: 8%; animation-delay: 2s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 300px; left: 85%; animation-delay: 3s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 150px; left: 75%; animation-delay: 4s;"><i class="fas fa-paw"></i></div>
  <jsp:include page="/common/footer.jsp" />
    
    <script>
        // 动态生成漂浮爪印
        function createFloatingPaw() {
            const paw = document.createElement('div');
            paw.classList.add('cat-paw');
            paw.innerHTML = '<i class="fas fa-paw"></i>';
            
            // 随机位置和动画
            const startLeft = Math.random() * 100;
            const startTop = Math.random() * 50 + 50;
            const duration = Math.random() * 10 + 10;
            const delay = Math.random() * 5;
            
            paw.style.left = `${startLeft}%`;
            paw.style.top = `${startTop}vh`;
            paw.style.animationDuration = `${duration}s`;
            paw.style.animationDelay = `${delay}s`;
            
            document.body.appendChild(paw);
            
            // 动画结束后移除元素
            setTimeout(() => {
                document.body.removeChild(paw);
            }, (duration + delay) * 1000);
        }
        
        // 每隔一段时间创建一个爪印
        setInterval(createFloatingPaw, 2000);
        
        // 表单提交事件
        document.querySelector('.register-form').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const email = document.getElementById('email').value;
            const nickname = document.getElementById('firstName').value;
            const catBreed = document.getElementById('lastName').value;
            
            if (email && nickname && catBreed) {
                // 显示成功消息
                alert(`喵~ ${nickname}，${catBreed}爱好者，注册成功！尽情购物吧~`);
                
                // 重置表单
                this.reset();
            } else {
                alert('请填写所有字段哦，喵~');
            }
        });
    </script>
</body>
</html>