import { Outlet, useNavigate, useLocation } from 'umi';
import { useEffect, useState } from 'react';
import Header from '@/components/Header';
import Sider from '@/components/Sider';
import styles from './index.less';

export default function BasicLayout() {
  const navigate = useNavigate();
  const location = useLocation();
  const [collapsed, setCollapsed] = useState(false);

  useEffect(() => {
    const token = localStorage.getItem('token');
    if (!token && location.pathname !== '/login') {
      navigate('/login');
    }
  }, [location.pathname, navigate]);

  return (
    <div className={styles.layout}>
      <Sider collapsed={collapsed} onCollapse={setCollapsed} />
      <div className={styles.main}>
        <Header onCollapse={setCollapsed} />
        <div className={styles.content}>
          <Outlet />
        </div>
      </div>
    </div>
  );
}
