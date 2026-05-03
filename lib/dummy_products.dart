final List<Map<String, dynamic>> dummyProducts = [
  // 💻 Laptops
  {
    'name': 'Dell Inspiron 15',
    'category': 'Laptops',
    'price': 58999,
    'rating': 4,
    'description': 'A reliable laptop for work and study with 11th Gen Intel i5 processor.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71pC69I3lzL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 57999, 'rating': 4, 'url': 'https://www.amazon.in/s?k=Dell+Inspiron+15'},
      {'platform': 'Flipkart', 'price': 58500, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=Dell+Inspiron+15'},
      {'platform': 'Croma', 'price': 58990, 'rating': 4, 'url': 'https://www.croma.com/search/?text=Dell+Inspiron+15'},
    ],
  },
  {
    'name': 'HP Pavilion 14',
    'category': 'Laptops',
    'price': 62999,
    'rating': 5,
    'description': 'Lightweight laptop with Intel i7 processor and long battery life.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61X7z1O5mHL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 61999, 'rating': 5, 'url': 'https://www.amazon.in/s?k=HP+Pavilion+14+laptop'},
      {'platform': 'Flipkart', 'price': 62500, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=HP+Pavilion+14+laptop'},
      {'platform': 'Croma', 'price': 62800, 'rating': 5, 'url': 'https://www.croma.com/search/?text=HP+Pavilion+14+laptop'},
    ],
  },

  // 📱 Mobiles
  {
    'name': 'iPhone 15',
    'category': 'Mobiles',
    'price': 79999,
    'rating': 5,
    'description': 'Apple’s latest smartphone with A16 Bionic chip and stunning OLED display.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61LT6vLR-LL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 78999, 'rating': 5, 'url': 'https://www.amazon.in/s?k=iPhone+15'},
      {'platform': 'Flipkart', 'price': 79990, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=iPhone+15'},
      {'platform': 'Croma', 'price': 79500, 'rating': 5, 'url': 'https://www.croma.com/search/?text=iPhone+15'},
    ],
  },
  {
    'name': 'Samsung Galaxy S24',
    'category': 'Mobiles',
    'price': 72999,
    'rating': 4,
    'description': 'Powerful smartphone with AMOLED 2X display and AI camera features.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71SXDh1CJHL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 72500, 'rating': 4, 'url': 'https://www.amazon.in/s?k=Samsung+Galaxy+S24'},
      {'platform': 'Flipkart', 'price': 72999, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=Samsung+Galaxy+S24'},
      {'platform': 'Croma', 'price': 73499, 'rating': 4, 'url': 'https://www.croma.com/search/?text=Samsung+Galaxy+S24'},
    ],
  },

  // 💄 Cosmetics
  {
    'name': 'Maybelline Fit Me Foundation',
    'category': 'Cosmetics',
    'price': 549,
    'rating': 5,
    'description': 'Matte finish foundation suitable for all skin types.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61snEAKgG5L._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 530, 'rating': 5, 'url': 'https://www.amazon.in/s?k=Maybelline+Fit+Me+Foundation'},
      {'platform': 'Flipkart', 'price': 540, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=Maybelline+Fit+Me+Foundation'},
      {'platform': 'Nykaa', 'price': 549, 'rating': 5, 'url': 'https://www.nykaa.com/search/result/?q=Maybelline+Fit+Me+Foundation'},
    ],
  },
  {
    'name': 'Lakme Eyeconic Kajal',
    'category': 'Cosmetics',
    'price': 249,
    'rating': 4,
    'description': 'Smudge-proof and waterproof kajal for all-day wear.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61StQqC1mCL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 230, 'rating': 4, 'url': 'https://www.amazon.in/s?k=Lakme+Eyeconic+Kajal'},
      {'platform': 'Flipkart', 'price': 240, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=Lakme+Eyeconic+Kajal'},
      {'platform': 'Nykaa', 'price': 249, 'rating': 4, 'url': 'https://www.nykaa.com/search/result/?q=Lakme+Eyeconic+Kajal'},
    ],
  },

  // 🎧 Headphones
  {
    'name': 'Sony WH-1000XM5',
    'category': 'Headphones',
    'price': 29999,
    'rating': 5,
    'description': 'Top noise-cancelling headphones with immersive sound.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61+tXcdeC5L._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 28999, 'rating': 5, 'url': 'https://www.amazon.in/s?k=Sony+WH-1000XM5'},
      {'platform': 'Flipkart', 'price': 29500, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=Sony+WH-1000XM5'},
      {'platform': 'Croma', 'price': 29899, 'rating': 5, 'url': 'https://www.croma.com/search/?text=Sony+WH-1000XM5'},
    ],
  },
  {
    'name': 'boAt Rockerz 550',
    'category': 'Headphones',
    'price': 1999,
    'rating': 4,
    'description': 'Affordable wireless headphones with 20-hour battery life.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61xXMF1mZTL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 1899, 'rating': 4, 'url': 'https://www.amazon.in/s?k=boAt+Rockerz+550'},
      {'platform': 'Flipkart', 'price': 1950, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=boAt+Rockerz+550'},
      {'platform': 'Croma', 'price': 1999, 'rating': 4, 'url': 'https://www.croma.com/search/?text=boAt+Rockerz+550'},
    ],
  },

  // 🏠 Home Appliances
  {
    'name': 'LG Refrigerator 260L',
    'category': 'Home Appliances',
    'price': 23999,
    'rating': 4,
    'description': 'Double door refrigerator with smart inverter compressor.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61dc4jNoEfL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 23500, 'rating': 4, 'url': 'https://www.amazon.in/s?k=LG+Refrigerator+260L'},
      {'platform': 'Flipkart', 'price': 23999, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=LG+Refrigerator+260L'},
      {'platform': 'Croma', 'price': 23899, 'rating': 4, 'url': 'https://www.croma.com/search/?text=LG+Refrigerator+260L'},
    ],
  },
  {
    'name': 'Samsung 6.5kg Washing Machine',
    'category': 'Home Appliances',
    'price': 17499,
    'rating': 5,
    'description': 'Fully automatic top-load washing machine with Eco Bubble technology.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71pDsY1N2GL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 17299, 'rating': 5, 'url': 'https://www.amazon.in/s?k=Samsung+6.5kg+Washing+Machine'},
      {'platform': 'Flipkart', 'price': 17499, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=Samsung+6.5kg+Washing+Machine'},
      {'platform': 'Croma', 'price': 17600, 'rating': 5, 'url': 'https://www.croma.com/search/?text=Samsung+6.5kg+Washing+Machine'},
    ],
  },

  // ⌚ Smartwatches
  {
    'name': 'Apple Watch Series 9',
    'category': 'Smartwatches',
    'price': 41999,
    'rating': 5,
    'description': 'Advanced health tracking smartwatch with Retina display.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71vCuRnBnwL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 40999, 'rating': 5, 'url': 'https://www.amazon.in/s?k=Apple+Watch+Series+9'},
      {'platform': 'Flipkart', 'price': 41500, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=Apple+Watch+Series+9'},
      {'platform': 'Croma', 'price': 41800, 'rating': 5, 'url': 'https://www.croma.com/search/?text=Apple+Watch+Series+9'},
    ],
  },
  {
    'name': 'Noise ColorFit Pro 4',
    'category': 'Smartwatches',
    'price': 3499,
    'rating': 4,
    'description': 'Budget smartwatch with fitness tracking and 7-day battery.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61dDUcYrFYL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 3299, 'rating': 4, 'url': 'https://www.amazon.in/s?k=Noise+ColorFit+Pro+4'},
      {'platform': 'Flipkart', 'price': 3399, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=Noise+ColorFit+Pro+4'},
      {'platform': 'Croma', 'price': 3499, 'rating': 4, 'url': 'https://www.croma.com/search/?text=Noise+ColorFit+Pro+4'},
    ],
  },

  // 🧸 Toys
  {
    'name': 'Lego Classic Bricks Box',
    'category': 'Toys',
    'price': 3499,
    'rating': 5,
    'description': 'Creative building toy set with 500+ colorful pieces.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71d16yB7YEL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 3399, 'rating': 5, 'url': 'https://www.amazon.in/s?k=Lego+Classic+Bricks+Box'},
      {'platform': 'Flipkart', 'price': 3450, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=Lego+Classic+Bricks+Box'},
      {'platform': 'Hamleys', 'price': 3499, 'rating': 5, 'url': 'https://www.hamleys.in/search?q=Lego+Classic+Bricks+Box'},
    ],
  },
  {
    'name': 'Hot Wheels Monster Trucks',
    'category': 'Toys',
    'price': 899,
    'rating': 4,
    'description': 'Fun collectible monster trucks for kids aged 4+.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61s6e3W09ZL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 849, 'rating': 4, 'url': 'https://www.amazon.in/s?k=Hot+Wheels+Monster+Trucks'},
      {'platform': 'Flipkart', 'price': 870, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=Hot+Wheels+Monster+Trucks'},
      {'platform': 'Hamleys', 'price': 899, 'rating': 4, 'url': 'https://www.hamleys.in/search?q=Hot+Wheels+Monster+Trucks'},
    ],
  },

  // 📺 TVs
  {
    'name': 'Sony Bravia 55 Inch 4K TV',
    'category': 'TVs',
    'price': 64999,
    'rating': 5,
    'description': 'Premium 4K LED TV with HDR10 and Dolby Audio support.',
    'imageUrl': 'https://m.media-amazon.com/images/I/81xGcBYNz6L._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 63999, 'rating': 5, 'url': 'https://www.amazon.in/s?k=Sony+Bravia+55+Inch+4K+TV'},
      {'platform': 'Flipkart', 'price': 64500, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=Sony+Bravia+55+Inch+4K+TV'},
      {'platform': 'Croma', 'price': 64999, 'rating': 5, 'url': 'https://www.croma.com/search/?text=Sony+Bravia+55+Inch+4K+TV'},
    ],
  },
  {
    'name': 'Samsung Crystal UHD 50 Inch TV',
    'category': 'TVs',
    'price': 49999,
    'rating': 4,
    'description': 'Crystal clear 4K smart TV with HDR and voice assistant.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71KZfQA-Y7L._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 48999, 'rating': 4, 'url': 'https://www.amazon.in/s?k=Samsung+Crystal+UHD+50+Inch+TV'},
      {'platform': 'Flipkart', 'price': 49500, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=Samsung+Crystal+UHD+50+Inch+TV'},
      {'platform': 'Croma', 'price': 49999, 'rating': 4, 'url': 'https://www.croma.com/search/?text=Samsung+Crystal+UHD+50+Inch+TV'},
    ],
  },
  // 👕 Fashion
  {
    'name': 'Nike Air Max Shoes',
    'category': 'Fashion',
    'price': 7499,
    'rating': 5,
    'description': 'Stylish Nike Air Max shoes for men with ultimate comfort.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71k+K6I-jUL._AC_UL600_FMwebp_QL65_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 7499, 'rating': 5, 'url': 'https://www.amazon.in/s?k=nike+air+max+shoes'},
      {'platform': 'Flipkart', 'price': 7399, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=nike+air+max+shoes'},
      {'platform': 'Croma', 'price': 7599, 'rating': 4, 'url': 'https://www.croma.com/search/?text=nike+air+max+shoes'},
    ]
  },
  {
    'name': 'Levi’s Men’s Denim Jacket',
    'category': 'Fashion',
    'price': 4499,
    'rating': 4,
    'description': 'Classic Levi’s denim jacket for men, perfect casual wear.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61KnA6W+XGL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 4499, 'rating': 5, 'url': 'https://www.amazon.in/s?k=levis+mens+denim+jacket'},
      {'platform': 'Flipkart', 'price': 4399, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=levis+mens+denim+jacket'},
      {'platform': 'Croma', 'price': 4599, 'rating': 5, 'url': 'https://www.croma.com/search/?text=levis+mens+denim+jacket'},
    ]
  },
  // 🥦 Groceries
  {
    'name': 'Tata Sampann Toor Dal',
    'category': 'Groceries',
    'price': 189,
    'rating': 5,
    'description': 'Tata Sampann unpolished toor dal, 1kg pack — rich in protein and taste.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71h8CRG2VbL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 189, 'rating': 5, 'url': 'https://www.amazon.in/s?k=tata+sampann+toor+dal'},
      {'platform': 'Flipkart', 'price': 179, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=tata+sampann+toor+dal'},
      {'platform': 'BigBasket', 'price': 195, 'rating': 3, 'url': 'https://www.bigbasket.com/ps/?q=tata+sampann+toor+dal'},
    ]
  },
  {
    'name': 'Fortune Sunlite Refined Oil',
    'category': 'Groceries',
    'price': 139,
    'rating': 4,
    'description': 'Fortune Sunlite sunflower refined oil — light and healthy choice for cooking.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71eBDX6ZrdL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 139, 'rating': 5, 'url': 'https://www.amazon.in/s?k=fortune+sunlite+refined+oil'},
      {'platform': 'Flipkart', 'price': 135, 'rating': 3, 'url': 'https://www.flipkart.com/search?q=fortune+sunlite+refined+oil'},
      {'platform': 'BigBasket', 'price': 145, 'rating': 4, 'url': 'https://www.bigbasket.com/ps/?q=fortune+sunlite+refined+oil'},
    ]
  },
  {
    'name': 'Aashirvaad Atta with Multigrains',
    'category': 'Groceries',
    'price': 289,
    'rating': 5,
    'description': 'Aashirvaad multigrain atta, 5kg pack for a healthy lifestyle.',
    'imageUrl': 'https://m.media-amazon.com/images/I/81S3Fm4lMQL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 289, 'rating': 4, 'url': 'https://www.amazon.in/s?k=aashirvaad+atta+multigrains'},
      {'platform': 'Flipkart', 'price': 279, 'rating': 5, 'url': 'https://www.flipkart.com/search?q=aashirvaad+atta+multigrains'},
      {'platform': 'BigBasket', 'price': 295, 'rating': 3, 'url': 'https://www.bigbasket.com/ps/?q=aashirvaad+atta+multigrains'},
    ]
  },
  {
    'name': 'Amul Taaza Milk 1L',
    'category': 'Groceries',
    'price': 70,
    'rating': 4,
    'description': 'Amul Taaza toned milk — pure, fresh, and nutritious for your family.',
    'imageUrl': 'https://m.media-amazon.com/images/I/61yjGpr8yVL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 70, 'rating': 5, 'url': 'https://www.amazon.in/s?k=amul+taaza+milk+1L'},
      {'platform': 'Flipkart', 'price': 68, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=amul+taaza+milk+1L'},
      {'platform': 'BigBasket', 'price': 72, 'rating': 5, 'url': 'https://www.bigbasket.com/ps/?q=amul+taaza+milk+1L'},
    ]
  },
  {
    'name': 'Red Label Tea 1kg',
    'category': 'Groceries',
    'price': 539,
    'rating': 5,
    'description': 'Brooke Bond Red Label Tea — strong aroma and great taste, 1kg pack.',
    'imageUrl': 'https://m.media-amazon.com/images/I/71xyawKAVGL._SL1500_.jpg',
    'comparison': [
      {'platform': 'Amazon', 'price': 539, 'rating': 5, 'url': 'https://www.amazon.in/s?k=red+label+tea+1kg'},
      {'platform': 'Flipkart', 'price': 529, 'rating': 4, 'url': 'https://www.flipkart.com/search?q=red+label+tea+1kg'},
      {'platform': 'BigBasket', 'price': 550, 'rating': 4, 'url': 'https://www.bigbasket.com/ps/?q=red+label+tea+1kg'},
    ]
  },
];

