// render-functions.js

// 渲染真实猫咪卡片
function renderRealCats() {
    const catsGrid = document.querySelector('.cats-grid');
    if (!catsGrid) return;
    
    let html = '';
    
    // 确保products.realCats存在
    if (window.products && window.products.realCats) {
        products.realCats.forEach(cat => {
            html += `
                <div class="horizontal-card">
                    <div class="card-image">
                        <img src="${cat.image}" alt="${cat.name}">
                        <div class="favorite-icon" data-product-id="${cat.id}">
                            <i class="${cat.isFavorited ? 'fas' : 'far'} fa-heart" 
                               style="${cat.isFavorited ? 'color: #FF8080;' : ''}"></i>
                        </div>
                    </div>
                    <div class="card-content">
                        <div>
                            <div class="cat-header">
                                <div class="cat-breed">${cat.breed}</div>
                                <h3 class="cat-name">${cat.name}</h3>
                            </div>
                            <div class="cat-details">
                                ${cat.details.map(detail => `
                                    <span><i class="${detail.icon}"></i> ${detail.text}</span>
                                `).join('')}
                            </div>
                            <p class="cat-description">${cat.description}</p>
                        </div>
                        <div class="card-footer">
                            <div class="price">
                                ${cat.originalPrice ? 
                                    `<span class="original-price">¥${cat.originalPrice.toLocaleString()}</span>` : ''}
                                <span class="current-price">¥${cat.price.toLocaleString()}</span>
                            </div>
                            <button class="add-to-cart" 
                                    data-product-id="${cat.id}"
                                    data-product-name="${cat.name}"
                                    data-product-breed="${cat.breed}"
                                    data-product-price="${cat.price}"
                                    data-product-image="${cat.image}">
                                <i class="fas fa-cart-plus"></i> 加入购物车
                            </button>
                        </div>
                    </div>
                </div>
            `;
        });
    } else {
        html = '<p class="no-data">暂无猫咪数据，请稍后再试</p>';
    }
    
    catsGrid.innerHTML = html;
}

// 初始化事件监听器
function initEventListeners() {
    // 收藏功能
    document.addEventListener('click', function(e) {
        if (e.target.closest('.favorite-icon')) {
            const icon = e.target.closest('.favorite-icon').querySelector('i');
            if (icon.classList.contains('far')) {
                icon.classList.remove('far');
                icon.classList.add('fas');
                icon.style.color = '#FF8080';
            } else {
                icon.classList.remove('fas');
                icon.classList.add('far');
                icon.style.color = '';
            }
        }
        
        // 添加到购物车功能
        if (e.target.closest('.add-to-cart')) {
            const button = e.target.closest('.add-to-cart');
            const originalBtn = button.innerHTML;
            
            button.innerHTML = '<i class="fas fa-check"></i> 已添加';
            button.classList.add('added');
            
            setTimeout(() => {
                button.innerHTML = originalBtn;
                button.classList.remove('added');
            }, 2000);
        }
        
        // 分类筛选功能
        if (e.target.classList.contains('filter-btn')) {
            document.querySelectorAll('.filter-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            e.target.classList.add('active');
            
            // 这里可以添加实际的筛选逻辑
            console.log('筛选条件:', e.target.textContent);
        }
    });
}

// 初始化函数
function initCatPage() {
    renderRealCats();
    initEventListeners();
}

// 当DOM加载完成后初始化
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initCatPage);
} else {
    initCatPage();
}