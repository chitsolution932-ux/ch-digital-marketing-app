import 'package:material_ui/material_ui.dart';

class CompanyInfo {
  static const String name = 'CH Digital Marketing';
  static const String shortName = 'CH Digital';
  static const String tagline = 'WE COMMIT. WE DELIVER.';
  static const String heroHeadline = "Meet Tomorrow's Challenges";
  static const String locationShort = 'Jaipur, India';
  static const String address =
      'P. N103, Mahesh Nagar, Jaitpuri Colony, Gopal Pura Mode, Jaipur, Rajasthan 302015';
  static const String phoneDisplay = '+91 79769 26116';
  static const String phoneRaw = '+917976926116';
  static const String whatsappDigits = '917976926116';
  static const String email = 'chitsolution932@gmail.com';
  static const String website = 'https://chdigitalmarketing.com/';
  static const String instagram = 'https://www.instagram.com/chdigitalsolution/';
  static const String facebook =
      'https://www.facebook.com/profile.php?id=61595104296844';
  static const String mapsQuery =
      'https://www.google.com/maps/search/?api=1&query=P.+N103,+Mahesh+Nagar,+Gopal+Pura+Mode,+Jaipur,+Rajasthan+302015';
}

class CompanyStat {
  final int value;
  final String suffix;
  final String label;

  const CompanyStat({
    required this.value,
    required this.suffix,
    required this.label,
  });
}

class ServiceItem {
  final String id;
  final String number;
  final String category;
  final String tag;
  final String title;
  final String shortDesc;
  final String fullDesc;
  final IconData icon;
  final List<String> deliverables;
  final List<String> techStack;
  final bool featured;

  const ServiceItem({
    required this.id,
    required this.number,
    required this.category,
    required this.tag,
    required this.title,
    required this.shortDesc,
    required this.fullDesc,
    required this.icon,
    required this.deliverables,
    required this.techStack,
    this.featured = false,
  });
}

class CaseStudyItem {
  final String id;
  final String tag;
  final String title;
  final String summary;
  final String challenge;
  final String solution;
  final String metric1Value;
  final String metric1Label;
  final String metric2Value;
  final String metric2Label;
  final IconData icon;

  const CaseStudyItem({
    required this.id,
    required this.tag,
    required this.title,
    required this.summary,
    required this.challenge,
    required this.solution,
    required this.metric1Value,
    required this.metric1Label,
    required this.metric2Value,
    required this.metric2Label,
    required this.icon,
  });
}

class IndustryItem {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;

  const IndustryItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
  });
}

class ClientReview {
  final String name;
  final String quote;
  final String role;

  const ClientReview({
    required this.name,
    required this.quote,
    this.role = 'Verified Client',
  });
}

class PlanItem {
  final String id;
  final String name;
  final String badge;
  final String priceLabel;
  final String periodLabel;
  final String subtitle;
  final bool isPopular;
  final List<String> features;
  final String ctaText;

  const PlanItem({
    required this.id,
    required this.name,
    required this.badge,
    required this.priceLabel,
    required this.periodLabel,
    required this.subtitle,
    required this.features,
    required this.ctaText,
    this.isPopular = false,
  });
}

class FaqItem {
  final String question;
  final String answer;

  const FaqItem({required this.question, required this.answer});
}

class CompanyData {
  static const List<CompanyStat> stats = [
    CompanyStat(value: 637, suffix: '+', label: 'Projects Done'),
    CompanyStat(value: 13, suffix: '+', label: 'Years Exp.'),
    CompanyStat(value: 4, suffix: '+', label: 'Branches'),
    CompanyStat(value: 99, suffix: '%', label: 'Satisfaction'),
  ];

  static const List<ServiceItem> services = [
    ServiceItem(
      id: 'app-dev',
      number: '01',
      category: 'App & Web',
      tag: 'ANDROID & iOS APPS',
      title: 'Mobile App Development',
      shortDesc:
          'High-performance Android & iOS applications engineered with smooth UI, native speed, and scalable architecture.',
      fullDesc:
          'We design and develop custom Android & iOS mobile applications tailored for startups, local businesses, and enterprise brands. From client showcase apps and booking platforms to e-commerce and CRM apps, we deliver Play Store & App Store ready builds.',
      icon: Icons.phone_iphone_rounded,
      featured: true,
      deliverables: [
        'Single Codebase for Android & iOS (Flutter / React Native)',
        'Custom Luxury UI/UX Design & Interactive Prototypes',
        'Admin Panel & Cloud Backend Integration',
        'Play Store & Apple App Store Publishing Support',
        'Dedicated Post-Launch Maintenance & Updates',
      ],
      techStack: ['Flutter', 'Android', 'iOS', 'Firebase', 'REST APIs'],
    ),
    ServiceItem(
      id: 'web-dev',
      number: '02',
      category: 'App & Web',
      tag: 'WEB DEVELOPMENT',
      title: 'Web Design & Development',
      shortDesc:
          'Fast, user-focused, SEO-ready websites built for brand credibility, mobile speed, and higher conversions.',
      fullDesc:
          'From corporate brand sites to custom web portals and high-converting landing pages, we craft responsive, fast-loading websites engineered to rank on Google and turn visitors into qualified enquiries.',
      icon: Icons.language_rounded,
      deliverables: [
        'Responsive Custom Website Design',
        'SEO-Ready Architecture & Fast Core Web Vitals',
        'Lead Capture & WhatsApp Integration',
        'Custom CMS & Business Dashboards',
      ],
      techStack: ['React', 'Next.js', 'HTML/CSS', 'Node.js', 'WordPress'],
    ),
    ServiceItem(
      id: 'seo',
      number: '03',
      category: 'Brand & SEO',
      tag: 'SEO & VISIBILITY',
      title: 'Search Engine Optimization',
      shortDesc:
          'Improve Google search visibility, rank locally in Jaipur & pan-India, and generate high-intent organic leads.',
      fullDesc:
          'Our technical, on-page, off-page, and local SEO strategies help your business rank on Google Search and Google Business Profile when customers are actively searching for your services.',
      icon: Icons.trending_up_rounded,
      deliverables: [
        'Google Business Profile & Local SEO Optimization',
        'Technical, On-Page & Off-Page SEO',
        'Keyword Research & Competitor Analysis',
        'Monthly Ranking & Traffic Growth Reports',
      ],
      techStack: ['Google Search Console', 'GA4', 'Local SEO', 'Schema'],
    ),
    ServiceItem(
      id: 'smm',
      number: '04',
      category: 'Marketing',
      tag: 'SOCIAL MEDIA',
      title: 'Social Media Marketing',
      shortDesc:
          'Grow your audience, reels reach, and customer trust across Instagram, Facebook, YouTube, and LinkedIn.',
      fullDesc:
          'We combine creative 4K shoots, high-retention reel editing, strategic calendars, and targeted social campaigns to turn your social profiles into consistent lead engines.',
      icon: Icons.campaign_rounded,
      deliverables: [
        'Monthly Branded Posts & 4K Reel Shoots',
        'Instagram, Facebook & YouTube Management',
        'Hashtag & Content Trend Research',
        'Community Engagement & Growth Tracking',
      ],
      techStack: ['Instagram', 'Facebook', 'YouTube', 'Meta Suite'],
    ),
    ServiceItem(
      id: 'perf',
      number: '05',
      category: 'Marketing',
      tag: 'GOOGLE ADS & ROI',
      title: 'Performance Marketing',
      shortDesc:
          'Data-driven Google Ads and Meta paid campaigns focused on qualified business leads and measurable ROI.',
      fullDesc:
          'Stop wasting ad spend. We engineer full-funnel paid campaigns across Google Search, Display, YouTube, and Meta Ads with crisp targeting, conversion tracking, and weekly optimization.',
      icon: Icons.bolt_rounded,
      deliverables: [
        'Google Search, Display & YouTube Ads',
        'Meta (Facebook & Instagram) Lead Campaigns',
        'Conversion Tracking & Landing Page Alignment',
        'ROI & Cost-Per-Lead Optimization',
      ],
      techStack: ['Google Ads', 'Meta Ads', 'Analytics', 'A/B Testing'],
    ),
    ServiceItem(
      id: 'brand',
      number: '06',
      category: 'Brand & SEO',
      tag: 'BRANDING & DESIGN',
      title: 'Brand Strategy & Graphic Design',
      shortDesc:
          'Build a distinctive brand identity with memorable logos, visual guidelines, and scroll-stopping creatives.',
      fullDesc:
          'Stand out in crowded markets with cohesive visual branding, messaging systems, pitch decks, packaging, and digital creatives designed to elevate customer perception.',
      icon: Icons.auto_awesome_rounded,
      deliverables: [
        'Logo & Brand Identity Guidelines',
        'Social Media & Ad Creative Systems',
        'Corporate Pitch Decks & Brochures',
        'UI Visual Systems for Web & Apps',
      ],
      techStack: ['Figma', 'Illustrator', 'Photoshop', 'After Effects'],
    ),
    ServiceItem(
      id: 'content',
      number: '07',
      category: 'Brand & SEO',
      tag: 'CONTENT MARKETING',
      title: 'Content & Video Production',
      shortDesc:
          'SEO-friendly blogs, ad copy, and 4K DSLR shoots that build topical authority and convert audiences.',
      fullDesc:
          'Great marketing runs on great storytelling. Our team produces search-optimized articles, high-converting scripts, and professional 4K video shoots tailored for your industry.',
      icon: Icons.videocam_rounded,
      deliverables: [
        '4K DSLR Commercial & Reel Shoots',
        'SEO Blog & Website Copywriting',
        'Ad Scriptwriting & Motion Edits',
        'Brand Storytelling Campaigns',
      ],
      techStack: ['4K Production', 'Premiere Pro', 'SEO Copy', 'Reels'],
    ),
  ];

  static const List<CaseStudyItem> caseStudies = [
    CaseStudyItem(
      id: 'cs-perf',
      tag: 'PERFORMANCE MARKETING • 2026',
      title: 'Turning Digital Visibility Into Qualified Business Growth',
      summary:
          'Full-funnel acquisition system combining search intent, conversion landing journeys, and paid lead acceleration.',
      challenge:
          'High ad spend with inconsistent lead quality and weak mobile landing conversion rates.',
      solution:
          'Rebuilt mobile-first landing journeys, restructured Google & Meta campaigns around high-intent keywords, and deployed automated WhatsApp lead routing.',
      metric1Value: '+186%',
      metric1Label: 'Organic Growth',
      metric2Value: '+74%',
      metric2Label: 'Qualified Leads',
      icon: Icons.rocket_launch_rounded,
    ),
    CaseStudyItem(
      id: 'cs-brand',
      tag: 'BRAND & SOCIAL • 2026',
      title: 'Building a Brand People Remember Online',
      summary:
          'Complete brand identity refresh paired with 4K video reels and community-driven social growth.',
      challenge:
          'Fragmented visual identity and low engagement across Instagram and YouTube channels.',
      solution:
          'Crafted a signature visual language, launched a consistent 4K reel calendar, and ran geo-targeted awareness campaigns across Jaipur & Rajasthan.',
      metric1Value: '+241%',
      metric1Label: 'Engagement',
      metric2Value: '+129%',
      metric2Label: 'Brand Reach',
      icon: Icons.diamond_rounded,
    ),
    CaseStudyItem(
      id: 'cs-seo',
      tag: 'SEO & CONTENT • 2026',
      title: 'From Invisible Online to #1 in Local Search',
      summary:
          'Long-term SEO & authority content strategy engineered around local search intent and technical speed.',
      challenge:
          'Zero page-one rankings for high-value service keywords and under-optimized Google Business Profile.',
      solution:
          'Executed technical SEO cleanup, local GBP optimization, schema markup, and topical authority pages targeting high-intent regional searches.',
      metric1Value: '+312%',
      metric1Label: 'Search Traffic',
      metric2Value: '+92%',
      metric2Label: 'Conversions',
      icon: Icons.search_rounded,
    ),
  ];

  static const List<IndustryItem> industries = [
    IndustryItem(
      title: 'Healthcare',
      subtitle: 'Clinics & Hospitals',
      description: 'Appointment apps, local SEO, GBP & patient trust campaigns.',
      icon: Icons.local_hospital_rounded,
    ),
    IndustryItem(
      title: 'Real Estate',
      subtitle: 'Builders & Brokers',
      description: 'Property showcase apps, virtual tours & qualified buyer leads.',
      icon: Icons.apartment_rounded,
    ),
    IndustryItem(
      title: 'E-Commerce',
      subtitle: 'D2C & Retail Brands',
      description: 'Mobile shopping apps, catalog UX & high-ROAS performance ads.',
      icon: Icons.shopping_bag_rounded,
    ),
    IndustryItem(
      title: 'Education',
      subtitle: 'Institutes & EdTech',
      description: 'Student portal apps, admission lead funnels & social branding.',
      icon: Icons.school_rounded,
    ),
    IndustryItem(
      title: 'Hospitality',
      subtitle: 'Hotels & Cafes',
      description: 'Table booking apps, local discovery & visual reel storytelling.',
      icon: Icons.restaurant_rounded,
    ),
    IndustryItem(
      title: 'Finance',
      subtitle: 'Advisory & Services',
      description: 'Credible digital presence, SEO authority & client inquiry apps.',
      icon: Icons.account_balance_rounded,
    ),
  ];

  static const List<ClientReview> reviews = [
    ClientReview(
      name: 'Gaurav Jain',
      quote:
          'One of the best digital marketing companies in all of Jaipur! The team is highly professional, hardworking, and quick in delivering results.',
    ),
    ClientReview(
      name: 'Shahbaz Khan',
      quote:
          'Excellent digital marketing services! The team is very professional, responsive, and understands the client\'s requirements really well.',
    ),
    ClientReview(
      name: 'Sandeep Singh',
      quote:
          'This company really gives you the best work in SEO, graphic designing, and video editing. Really appreciate the whole team for growing my business digitally.',
    ),
    ClientReview(
      name: 'Rao Jatin',
      quote:
          'Best digital marketing company in Jaipur. Their services are very helpful for business growth. Thank you CH Digital Solutions!',
    ),
    ClientReview(
      name: 'Divyanshu Kumar',
      quote:
          'It\'s the best digital marketing company in whole Jaipur. Employee behavior is very good and they work very hard and fast.',
    ),
    ClientReview(
      name: 'Mohsin Khan',
      quote:
          'Very helpful team and measurable business growth. Always responsive and dedicated to delivering quality results on time.',
    ),
  ];

  static const List<PlanItem> marketingPlans = [
    PlanItem(
      id: 'mkt-basic',
      name: 'Basic Plan',
      badge: 'LIMITED OFFER',
      priceLabel: '₹2,999',
      periodLabel: '/month',
      subtitle: 'Essential digital presence for growing local businesses.',
      features: [
        '4 Social Media Posts / Monthly',
        '4 Professional Videos Edited / Monthly',
        'Facebook, Instagram & Google Profile Management',
        'Regular Story & Feed Uploads',
        'Google Business Profile Setup & Management',
        '4 Target Keywords & SEO Tracking',
      ],
      ctaText: 'Inquire on WhatsApp',
    ),
    PlanItem(
      id: 'mkt-standard',
      name: 'Standard Plan',
      badge: 'MOST POPULAR',
      priceLabel: '₹4,999',
      periodLabel: '/month',
      subtitle: 'Complete social, shoot & SEO growth engine for brands.',
      isPopular: true,
      features: [
        '9 Social Media Posts / Monthly',
        '4 Videos Shoot & Edit / Monthly',
        'Facebook, Instagram, YouTube & Google Management',
        'Profile Optimization & Hashtag Research',
        'Facebook & Instagram Ad Campaign Management',
        'On-Page, Off-Page & Technical SEO',
        'Google Business Profile Optimization',
        '6 Target Keywords & SEO Tracking',
      ],
      ctaText: 'Get Offer on WhatsApp',
    ),
    PlanItem(
      id: 'mkt-premium',
      name: 'Premium VIP Plan',
      badge: 'ALL VIP BENEFITS',
      priceLabel: '₹7,999',
      periodLabel: '/month',
      subtitle: '4K production, Google Ads & full-scale brand dominance.',
      features: [
        '9 Social Media Posts + Full Content Creation',
        '5 DSLR 4K Camera Shoots & Edits / Month',
        'FB, Instagram, YouTube & Google Management',
        'Complete On-Page, Off-Page & Technical SEO',
        'Daily Google Updates (2x Daily) + 6 Keywords',
        'Google Ads & Meta Campaign Management',
        'Review & Online Reputation Management',
      ],
      ctaText: 'Claim VIP Offer',
    ),
  ];

  static const List<PlanItem> appPackages = [
    PlanItem(
      id: 'app-showcase',
      name: 'Business Showcase App',
      badge: 'ANDROID + iOS',
      priceLabel: 'Custom Quote',
      periodLabel: '2–3 Weeks',
      subtitle:
          'Brand & portfolio mobile app to impress clients — just like this CH Digital app.',
      features: [
        'Android (APK/Play Store) + iOS Build Ready',
        'Custom Brand Theme, Splash & App Icon',
        'Services, Case Studies & Package Screens',
        'Direct WhatsApp, Call & Lead Inquiry Integration',
        'Zero Payment Gateway Hassle — Pure Lead Gen',
      ],
      ctaText: 'Request App Proposal',
    ),
    PlanItem(
      id: 'app-growth',
      name: 'Growth Commercial App',
      badge: 'MOST REQUESTED',
      priceLabel: 'Custom Quote',
      periodLabel: '4–6 Weeks',
      subtitle:
          'Full-featured customer app for E-Commerce, Real Estate, Clinics or Bookings.',
      isPopular: true,
      features: [
        'Native-Speed Flutter Android & iOS Apps',
        'Cloud Backend + Real-Time Admin Panel',
        'Push Notifications & Offer Banners',
        'Interactive Catalogs, Filters & Booking Flows',
        'Play Store & Apple App Store Publishing',
        '60 Days Priority Support & Updates',
      ],
      ctaText: 'Book App Strategy Call',
    ),
    PlanItem(
      id: 'app-enterprise',
      name: 'Custom Enterprise MVP',
      badge: 'SCALABLE',
      priceLabel: 'Custom Quote',
      periodLabel: '6–10 Weeks',
      subtitle:
          'Tailored startup & multi-branch mobile ecosystems with analytics & CRM.',
      features: [
        'Dedicated UI/UX Prototype & Architecture',
        'Multi-Role Apps (Customer + Partner + Admin)',
        'Custom REST/GraphQL API & Cloud Hosting',
        'Multi-Language (English / Hindi) Support',
        'Analytics Dashboard & Performance Monitoring',
      ],
      ctaText: 'Discuss Custom App',
    ),
  ];

  static const List<FaqItem> faqs = [
    FaqItem(
      question: 'Does CH Digital Marketing build both Android and iOS apps?',
      answer:
          'Yes! We develop high-performance cross-platform and native mobile apps for both Android and iOS using Flutter and modern cloud backends, handling UI/UX, development, and store deployment.',
    ),
    FaqItem(
      question: 'Why is there no payment gateway inside this app?',
      answer:
          'This application is designed as an official brand experience and live app development showcase. Every service and package inquiry connects you directly with our Jaipur strategy team via WhatsApp or Call for personalized consultation.',
    ),
    FaqItem(
      question: 'What digital marketing services do you provide in Jaipur & India?',
      answer:
          'We offer complete SEO, Google Business Profile optimization, Social Media Marketing, 4K Reel Shoots, Google Ads & Performance Marketing, Website Development, Mobile App Development, and Branding.',
    ),
    FaqItem(
      question: 'How quickly can you deliver a custom business app?',
      answer:
          'A branded company showcase app can be delivered in 2–3 weeks, while full-featured commercial booking, real estate, or e-commerce apps typically take 4–8 weeks depending on features.',
    ),
  ];
}
