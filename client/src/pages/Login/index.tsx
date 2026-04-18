import { LoginForm } from 'antd-mobile';
import { useState } from 'react';
import { history } from 'umi';
import { login } from '@/services/auth';
import styles from './index.less';

export default function Login() {
  const [loading, setLoading] = useState(false);

  const onFinish = async (values: any) => {
    setLoading(true);
    try {
      const response = await login(values);
      localStorage.setItem('token', response.access_token);
      localStorage.setItem('user', JSON.stringify(response.user));
      history.push('/dashboard');
    } catch (error) {
      console.error('登录失败:', error);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className={styles.container}>
      <div className={styles.logo}>
        <h1>广告 CRM 管理系统</h1>
      </div>
      <LoginForm
        onFinish={onFinish}
        loading={loading}
        initialValues={{ username: 'admin', password: 'admin123' }}
      >
        <LoginForm.Name
          name="username"
          label="用户名"
          rules={[{ required: true, message: '请输入用户名' }]}
        />
        <LoginForm.Password
          name="password"
          label="密码"
          rules={[{ required: true, message: '请输入密码' }]}
        />
      </LoginForm>
    </div>
  );
}
