import request from '@/utils/request';

export interface LoginParams {
  username: string;
  password: string;
}

export interface LoginResponse {
  access_token: string;
  user: {
    id: number;
    username: string;
    email?: string;
    role: string;
    avatar?: string;
  };
}

export async function login(data: LoginParams): Promise<LoginResponse> {
  return request.post('/auth/login', data);
}

export async function getProfile() {
  return request.get('/users/profile');
}

export async function logout() {
  localStorage.removeItem('token');
  localStorage.removeItem('user');
}
