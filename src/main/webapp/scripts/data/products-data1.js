/**
 * 
 */

window.products = {
  catProducts: [
    {
      id: "P001",
      category: "猫粮零食",
      name: "天然无谷猫粮",
      image: "styles/images/猫粮.png",
      details: [
        { icon: "fas fa-weight", text: "5kg" },
        { icon: "fas fa-fish", text: "三文鱼配方" },
        { icon: "fas fa-star", text: "全年龄段" }
      ],
      description: "这款天然无谷猫粮采用新鲜三文鱼为主要原料，富含Omega-3脂肪酸，有助于猫咪皮肤健康和毛发亮泽。无人工添加剂，营养均衡全面。",
      price: "¥272",
      originalPrice: "¥320",
      discountTag: "-15%",
      isFavorited: false
    },
    {
      id: "P002",
      category: "猫玩具",
      name: "智能激光逗猫玩具",
      image: "styles/images/激光玩具.jpg",
      details: [
        { icon: "fas fa-battery-full", text: "USB充电" },
        { icon: "fas fa-random", text: "随机模式" },
        { icon: "fas fa-clock", text: "定时关闭" }
      ],
      description: "这款智能激光逗猫玩具采用安全激光设计，多种运动模式随机切换，帮助猫咪释放精力。可设置15-30分钟自动关闭，适合忙碌的猫主人。",
      price: "¥189",
      originalPrice: null,
      discountTag: "新品",
      isFavorited: false
    },
	{
	  id: "P003",
	  category: "猫爬架",
	  name: "豪华多层猫爬架",
	  image: "styles/images/猫爬架.jpg",
	  details: [
	    { icon: "fas fa-ruler-combined", text: "高1.8米" },
	    { icon: "fas fa-couch", text: "含猫窝" },
	    { icon: "fas fa-cat", text: "多猫适用" }
	  ],
	  description: "这款猫爬架采用环保材料制成，包含多个平台、猫窝和抓柱，满足猫咪攀爬、休息和磨爪的需求。稳固结构设计，承重能力强。",
	  price: "¥699",
	  originalPrice:"¥850",
	  discountTag: null,
	  isFavorited: false
	},
	{
		  id: "P004",
		  category: "猫窝床垫",
		  name: "冬季保暖猫窝",
		  image: "styles/images/冬季猫窝.jpg",
		  details: [
		    { icon: "fas fa-thermometer-half", text: "保暖内胆" },
		    { icon: "fas fa-ruler", text: "直径45cm" },
		    { icon: "fas fa-snowflake", text: "可拆洗" }
		  ],
		  description: "这款冬季保暖猫窝采用高密度海绵和绒毛内胆，提供温暖舒适的休息环境。防水底面设计，可拆卸清洗，适合各种体型的猫咪。",
		  price: " ¥224",
		  originalPrice:"¥280",
		  discountTag: "-20%",
		  isFavorited: false
		}
 
  ]};