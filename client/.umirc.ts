import { defineConfig } from 'umi';

export default defineConfig({
  title: '广告 CRM 管理系统',
  favicon: '/favicon.ico',
  logo: '/logo.svg',
  
  // 路由配置
  routes: [
    {
      path: '/login',
      component: '@/pages/Login',
    },
    {
      path: '/',
      component: '@/layouts/BasicLayout',
      routes: [
        { path: '/', redirect: '/dashboard' },
        { path: '/dashboard', component: '@/pages/Dashboard', name: '工作台' },
        { path: '/landing-page', component: '@/pages/LandingPage', name: '落地页管理' },
        { path: '/customer', component: '@/pages/Customer', name: '客户管理' },
        { path: '/analysis', component: '@/pages/Analysis', name: '数据分析' },
        { path: '/settings', component: '@/pages/Settings', name: '系统设置' },
      ],
    },
  ],
  
  // 代理配置
  proxy: {
    '/api': {
      target: 'http://localhost:3000',
      changeOrigin: true,
    },
  },
  
  // 主题配置
  theme: {
    '@primary-color': '#1677ff',
  },
  
  npmClient: 'npm',
});
