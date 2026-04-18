import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { AuthModule } from './modules/auth/auth.module';
import { UserModule } from './modules/user/user.module';
import { LandingPageModule } from './modules/landing-page/landing-page.module';
import { CustomerModule } from './modules/customer/customer.module';
import { AnalysisModule } from './modules/analysis/analysis.module';

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
      envFilePath: '.env',
    }),
    AuthModule,
    UserModule,
    LandingPageModule,
    CustomerModule,
    AnalysisModule,
  ],
})
export class AppModule {}
