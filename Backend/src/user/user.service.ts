import { Injectable } from '@nestjs/common';
import { PrismaService } from 'src/prisma/prisma.service';
import { JwtService } from '@nestjs/jwt';
import { Prisma } from '@prisma/client';

@Injectable()
export class UserService {
  constructor(
    private prisma: PrismaService,
    private jwtService: JwtService,
  ) {}

  async create(data: Prisma.UserCreateInput) {
    const existingUser = await this.prisma.user.findUnique({
      where: {
        email: data.email,
      },
    });

    const user = existingUser
      ? existingUser
      : await this.prisma.user.create({
          data,
        });

    const token = this.jwtService.sign({
      userId: user.id,
      name: user.name,
      email: user.email,
    });

    return { user, token };
  }

  async fetchUser(data: { email: string }) {
    const user = await this.prisma.user.findUnique({
      where: {
        email: data.email,
      },
    });

    if (!user) {
      throw new Error('User not found');
    }

    return user;
  }
}
