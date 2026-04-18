import { Menu } from 'antd';
import {
  DashboardOutlined,
  FileTextOutlined,
  TeamOutlined,
  BarChartOutlined,
  SettingOutlined,
} from '@ant-design/icons';
import { useNavigate, useLocation } from 'umi';
import styles from './index.less';

interface SiderProps {
  collapsed: boolean;
  onCollapse: (collapsed: boolean) => void;
}

export default function Sider({ collapsed, onCollapse }: SiderProps) {
  const navigate = useNavigate();
  const location = useLocation();

  const menuItems = [
    {
      key: '/dashboard',
      icon: <DashboardOutlined />,
      label: '工作台',
    },
    {
      key: '/landing-page',
      icon: <FileTextOutlined />,
      label: '落地页管理',
    },
    {
      key: '/customer',
      icon: <TeamOutlined />,
      label: '客户管理',
    },
    {
      key: '/analysis',
      icon: <BarChartOutlined />,
      label: '数据分析',
    },
    {
      key: '/settings',
      icon: <SettingOutlined />,
      label: '系统设置',
    },
  ];

  return (
    <div className={styles.sider}>
      <div className={styles.logo}>
        {!collapsed && <h2>广告 CRM</h2>}
      </div>
      <Menu
        mode="inline"
        selectedKeys={[location.pathname]}
        items={menuItems}
        onClick={({ key }) => navigate(key)}
        inlineCollapsed={collapsed}
      />
    </div>
  );
}
