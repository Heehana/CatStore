<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪商店管理面板</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/register.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="cat-header">
        <h1>猫咪商店管理面板</h1>
        <p>喵~ 欢迎回来，管理员！</p>
    </div>

    <section id="admin">
        <div class="form-container">
            <h1>
                <i class="fas fa-user-shield"></i>
                管理员菜单
            </h1>
            
            <div class="admin-actions">
                <div class="action-card">
                    <div class="action-icon">
                        <i class="fas fa-file-invoice"></i>
                    </div>
                    <div class="action-title">发票管理</div>
                    <div class="action-description">
                        处理客户订单发票，查看订单状态，更新发货信息。
                    </div>
  <!-- 处理发票按钮 -->
                    <form action="<c:url value='/adminController/displayInvoices'/>" method="post">
                        <button type="submit" class="btn-action">
                            <i class="fas fa-paw"></i> 处理发票
                        </button>
                    </form>
                </div>
                
                <div class="action-card">
                    <div class="action-icon">
                        <i class="fas fa-chart-bar"></i>
                    </div>
                    <div class="action-title">销售报表</div>
                    <div class="action-description">
                        查看商店销售数据，分析热门商品，生成销售报告。
                    </div>
   <!-- 查看报表按钮 -->
                    <form action="reports.jsp" method="post">
                        <button type="submit" class="btn-action">
                            <i class="fas fa-paw"></i> 查看报表
                        </button>
                    </form>
                    <form action="adminProducts.jsp" method="post">
                        <button type="submit" class="btn-action">
                            <i class="fas fa-paw"></i> 增加商品
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </section>
    
    <!-- 漂浮的爪印背景元素 -->
    <div class="cat-paw" style="top: 150px; left: 5%; animation-delay: 0s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 350px; left: 15%; animation-delay: 2s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 500px; left: 8%; animation-delay: 4s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 200px; left: 85%; animation-delay: 1s;"><i class="fas fa-paw"></i></div>
    <div class="cat-paw" style="top: 400px; left: 75%; animation-delay: 3s;"><i class="fas fa-paw"></i></div>
    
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
        
        // 为管理卡片添加点击效果
        const actionCards = document.querySelectorAll('.action-card');
        actionCards.forEach(card => {
            card.addEventListener('click', () => {
                card.classList.add('click-effect');
                setTimeout(() => {
                    card.classList.remove('click-effect');
                }, 300);
            });
        });
    </script>
</body>
</html>