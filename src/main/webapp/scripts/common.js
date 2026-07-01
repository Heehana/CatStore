/**
 *scripts/common.js 
 */
 // 确保在引入此文件之前已经引入了jQuery

 $(document).ready(function() {
     // 初始化购物车数量
     updateCartCount();

     // 添加购物车点击事件
     $('.add-to-cart').click(function(e) {
         e.preventDefault();
         const button = $(this);
         const productId = button.data('product-id');
         const productName = button.data('product-name');
         
         // 添加临时禁用状态防止重复点击
         button.prop('disabled', true).addClass('loading');
         
         // 获取CSRF令牌
         const csrfToken = $("meta[name='_csrf']").attr("content");
         const csrfHeader = $("meta[name='_csrf_header']").attr("content");
         
         // 发送AJAX请求
         $.ajax({
             type: "POST",
             url: "${pageContext.request.contextPath}/order/addItem",
             headers: { [csrfHeader]: csrfToken },
             data: { productCode: productId },
             success: function(response) {
                 // 解析后端返回的HTML页面
                 const parser = new DOMParser();
                 const doc = parser.parseFromString(response, "text/html");
                 
                 // 从响应中提取购物车数量
                 const cartCount = $(doc).find('.cart-count').text() || 0;
                 $('.cart-count').text(cartCount);
                 
                 // 显示成功通知
                 showCartNotification(productName);
                 
                 // 按钮状态反馈
                 buttonFeedback(button);
             },
             error: function(xhr) {
                 console.error("添加失败:", xhr.responseText);
                 alert("添加购物车失败: " + xhr.statusText);
             },
             complete: function() {
                 button.prop('disabled', false).removeClass('loading');
             }
         });
     });
 });

 // 更新购物车计数
 function updateCartCount() {
     // 从当前页面获取购物车数量
     const cartCount = $('.cart-count').text() || 0;
     $('.cart-count').text(cartCount);
 }

 // 显示购物车通知
 function showCartNotification(productName) {
     const notification = $(`
         <div class="cart-notification">
             <i class="fas fa-check-circle"></i> 已添加 ${productName} 到购物车
         </div>
     `);
     
     $('body').append(notification);
     
     setTimeout(() => {
         notification.fadeOut(() => notification.remove());
     }, 3000);
 }

 // 按钮反馈效果
 function buttonFeedback(button) {
     const originalBtn = button.html();
     button.html('<i class="fas fa-check"></i> 已添加');
     button.addClass('added');
     
     setTimeout(() => {
         button.html(originalBtn);
         button.removeClass('added');
     }, 2000);
 }
 // 显示购物车通知
 function showCartNotification(productName) {
     const notification = $(`
         <div class="cart-notification">
             <i class="fas fa-check-circle"></i> 已添加 ${productName} 到购物车
         </div>
     `);
     
     $('body').append(notification);
     
     setTimeout(() => {
         notification.fadeOut(() => notification.remove());
     }, 3000);
 }

 // 按钮反馈效果
 function buttonFeedback(button) {
     const originalBtn = button.html();
     button.html('<i class="fas fa-check"></i> 已添加');
     button.addClass('added');
     
     setTimeout(() => {
         button.html(originalBtn);
         button.removeClass('added');
     }, 2000);
 }

 // 移除以下冗余代码：
 // - updateCartDisplay() 函数
 // - 全局 cart 数组
 // - 所有操作 cart 数组的代码
     
  
  // 分类过滤功能
  document.querySelectorAll('.filter-btn').forEach(btn => {
    btn.addEventListener('click', function() {
      document.querySelectorAll('.filter-btn').forEach(b => {
        b.classList.remove('active');
      });
      this.classList.add('active');
      // 实际过滤逻辑可以在这里实现
    });
  });
  
  // 导航栏滚动效果
  window.addEventListener('scroll', function() {
    const nav = document.querySelector('nav');
    if (!nav) return;
    
    if (window.scrollY > 100) {
      nav.style.background = 'rgba(0, 0, 0, 0.95)';
    } else {
      nav.style.background = '#000';
    }
  });