import { Card, Row, Col, Statistic } from 'antd';
import {
  FileTextOutlined,
  TeamOutlined,
  EyeOutlined,
  DollarOutlined,
} from '@ant-design/icons';

export default function Dashboard() {
  return (
    <div>
      <h1>工作台</h1>
      <Row gutter={16}>
        <Col span={6}>
          <Card>
            <Statistic
              title="落地页总数"
              value={163}
              prefix={<FileTextOutlined />}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="客户总数"
              value={1258}
              prefix={<TeamOutlined />}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="今日浏览"
              value={3562}
              prefix={<EyeOutlined />}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="本月收入"
              value={89650}
              prefix={<DollarOutlined />}
              precision={2}
            />
          </Card>
        </Col>
      </Row>
    </div>
  );
}
