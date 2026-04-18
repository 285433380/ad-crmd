import { Layout, Avatar, Dropdown } from 'antd';
import { MenuFoldOutlined, MenuUnfoldOutlined } from '@ant-design/icons';
import { useState } from 'react';
import styles from './index.less';

const { Header } = Layout;

interface HeaderProps {
  onCollapse: (collapsed: boolean) => void;
}

export default function AppHeader({ onCollapse }: HeaderProps) {
  const [user] = useState(() => {
    const saved = localStorage.getItem('user');
    return saved ? JSON.parse(saved) : null;
  });

  const menuItems = [
    { key: 'profile', label: '个人中心' },
    { key: 'logout', label: '退出登录' },
  ];

  const onMenuClick = (key: string) => {
    if (key === 'logout') {
      localStorage.removeItem('token');
      localStorage.removeItem('user');
      window.location.href = '/login';
    }
  };

  return (
    <Header className={styles.header}>
      <button
        className={styles.trigger}
        onClick={() => onCollapse(true)}
      >
        <MenuFoldOutlined />
      </button>
      <div className={styles.right}>
        <Dropdown
          menu={{ items: menuItems, onClick: (e) => onMenuClick(e.key) }}
        >
          <div className={styles.user}>
            <Avatar size="small" icon={user?.avatar ? undefined : '👤'} src={user?.avatar} />
            <span className={styles.username}>{user?.username || '用户'}</span>
          </div>
        </Dropdown>
      </div>
    </Header>
  );
}
