/**
 * 
 */
// /scripts/data/products-data.js

window.products = { 
  realCats: [
    {
      id: "C001",
      breed: "暹罗猫",
      name: "蓝眼睛王子",
      image: "https://images.unsplash.com/photo-1592194996308-7b43878e84a6",
      details: [
        { icon: "fas fa-birthday-cake", text: "4个月" },
        { icon: "fas fa-venus", text: "公" },
        { icon: "fas fa-syringe", text: "已接种疫苗" }
      ],
      description: "这只暹罗猫拥有标志性的蓝眼睛和奶油色的毛发。它们聪明活泼，喜欢与人互动，叫声独特而悦耳。非常适合喜欢与猫咪互动的家庭。",
      price: "¥6,200",
      originalPrice: "¥7,500",
      isFavorited: false
    },
    {
      id: "C002",
      breed: "美国短毛猫",
      name: "虎斑小勇士",
      image: "https://images.unsplash.com/photo-1543852786-1cf6624b9987",
      details: [
        { icon: "fas fa-birthday-cake", text: "5个月" },
        { icon: "fas fa-mars", text: "公" },
        { icon: "fas fa-syringe", text: "已接种疫苗" }
      ],
      description: "这只美国短毛猫拥有独特的虎斑纹和强健的体格。性格温和而友善，好奇心强但不会过于调皮。非常适合有儿童的家庭。",
      price: "¥4,800",
      originalPrice: "¥5,500",
      isFavorited: false
    },
	{
	     id: "C003",
	     breed: "波斯猫",
	     name: "贵族公主",
	     image: "https://images.unsplash.com/photo-1543852786-1cf6624b9987",
	     details: [
	       { icon: "fas fa-birthday-cake", text: "6个月" },
	       { icon: "fas fa-mars", text: "母" },
	       { icon: "fas fa-syringe", text: "已接种疫苗" },
		   { icon: "fas fa-cut", text: "已做美容" }
	     ],
	     description: "这只纯种波斯猫有着丝滑的长毛和优雅的气质。性格温顺安静，喜欢被温柔地对待。需要定期梳理毛发，适合精致的主人。",
	     price: "¥10,500",
	     originalPrice: "¥12,000",
	     isFavorited: false
	   },
	   {
	        id: "C004",
	        breed: "苏格兰折耳猫",
	        name: "折耳小天使",
	        image: "https://images.unsplash.com/photo-1543852786-1cf6624b9987",
	        details: [
	          { icon: "fas fa-birthday-cake", text: "4个月" },
	          { icon: "fas fa-mars", text: "公" },
	          { icon: "fas fa-syringe", text: "已接种疫苗" }
	        ],
	        description: "这只苏格兰折耳猫有着可爱的折耳和圆溜溜的大眼睛。性格温和安静，喜欢蜷缩在主人的腿上。非常适合小户型公寓。",
	        price: "¥7,800",
	        originalPrice: "¥9,000",
	        isFavorited: false
	      }
  ]
};
