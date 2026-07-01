<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪管理员登录</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/register.css">
<!-- start the middle column -->
</head>

<body>
<jsp:include page="/common/navbar.jsp">
    <jsp:param name="activePage" value="home"/></jsp:include>

<div class="cat-header">
    <h1>猫咪管理员登录 - 错误</h1>
    <p>登录失败！</p>
</div>

<div class="form-container">
        <div class="cat-icon">
            <i class="fas fa-cat"></i>
        </div>
         <div class="form-intro">
        <h2>管理员登录失败</h2>
        </div>
        
        <div class="error-tip">
        <i class="fas fa-lightbulb"></i>
            <p>登录失败！请确保您的用户名和密码正确</p>
        </div>
         
       
        <form class="register-form" action="j_security_check" method="post">
            <div class="form-group">
                <label for="username">用户名</label>
                <div class="input-with-icon">
                    <i class="fas fa-user"></i>
                    <input type="text" name="j_username" id="username" placeholder="重新输入管理员账号" required>
                </div>
            </div>
            
            <div class="form-group">
                <label for="password"><i class="fas fa-lock"></i> 密码</label>     
                    <input type="password" name="j_password" id="password" placeholder="重新输入管理员密码" required>   
            </div>
            
 			<button type="submit" class="btn-cat" value="Login">
                <i class="fas fa-paw"></i> 登 录 系 统
            </button>
        </form>
        
        <!-- 装饰 -->
         <div class="cat-features">
            <div class="cat-feature">
                <i class="fas fa-database"></i>
                <div class="feature-title">产品管理</div>
            </div>
            <div class="cat-feature">
                <i class="fas fa-users-cog"></i>
                <div class="feature-title">用户管理</div>
            </div>
            <div class="cat-feature">
                <i class="fas fa-chart-line"></i>
                <div class="feature-title">数据分析</div>
            </div>
            <div class="cat-feature">
                <i class="fas fa-cog"></i>
                <div class="feature-title">系统设置</div>
            </div>
        </div>
</div>
 
    <!-- 漂浮的爪印背景元素 -->
    <div class="cat-paw" style="top: 200px; left: 5%; animation-delay: 0s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 300px; left: 15%; animation-delay: 2s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 500px; left: 8%; animation-delay: 4s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 400px; left: 85%; animation-delay: 1s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 250px; left: 75%; animation-delay: 3s;"><i class="fas fa-paw"></i></div>
    

<!-- end the middle column -->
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
                if (document.body.contains(paw)) {
                    document.body.removeChild(paw);
                }
            }, (duration + delay) * 1000);
        }
        
        // 每隔一段时间创建一个爪印
        setInterval(createFloatingPaw, 3000);
        
        // 表单提交效果
        document.querySelector('.login-form').addEventListener('submit', function(e) {
            const submitBtn = this.querySelector('.btn-login');
            const originalText = submitBtn.innerHTML;
            
            // 模拟加载效果
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> 验证中...';
            submitBtn.disabled = true;
            
            // 实际环境中不需要这个setTimeout，这里仅用于演示
            setTimeout(() => {
                submitBtn.innerHTML = originalText;
                submitBtn.disabled = false;
            }, 2000);
        });
        
        // 背景爪印动画效果
        const paws = document.querySelectorAll('.cat-paw');
        paws.forEach(paw => {
            paw.style.animationDuration = `${Math.random() * 8 + 8}s`;
        });
    </script>
</body>
</html>