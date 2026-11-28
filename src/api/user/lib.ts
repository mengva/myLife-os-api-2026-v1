import { Prisma, Role } from "@prisma/client";
import bcrypt from "bcrypt";

import { findOneUserervice } from "./service";
import { BuildNewUser, UserRecord } from "./types";

export const buildUserRecord = async (data: UserRecord) => {
  const { firstName, lastName, phone, email, password, role, isActive, username } = data;
  const userRecord: UserRecord = {
    firstName, lastName, phone, email, role, isActive, username,
  };
  if (password && password.trim() !== "") {
    const saltRounds = 10;
    const hashedPassword = await bcrypt.hash(password, saltRounds);
    userRecord.password = hashedPassword;
  }
  return userRecord;
};

export const hashPassword = (password: string): string => {
  const saltRounds = 10;
  const salt = bcrypt.genSaltSync(saltRounds);
  return bcrypt.hashSync(password, salt);
};



export const buildNewUser = ({
  firstName,
  lastName,
  phone,
  email,
  password,
  role,
  username,
}: BuildNewUser) => ({
  firstName,
  lastName,
  phone,
  username,
  email,
  password,
  role: role || Role.ADMIN,
});

export const isPhoneNumberTaken = async (phone: string): Promise<boolean> => {
  const user = await findOneUserervice(phone);
  return !!user;
};

export const validatePassword = (plainPassword: string, hashedPassword: string): boolean => {
  return bcrypt.compareSync(plainPassword, hashedPassword);
};

export const buildPayload = (user: any) => ({
  id: user.id,
  phone: user.phone,
  role: [user.role],
  firstName: user.firstName,
  email: user.email,
});

export const buildWhereClause = ({
  search,
}: {
  search?: any;
}): Prisma.userWhereInput => {
  const whereClause: Prisma.userWhereInput = {};
  if (search) {
    whereClause.OR = [
      { firstName: { contains: search, mode: "insensitive" } },
      { lastName: { contains: search, mode: "insensitive" } },
      { email: { contains: search, mode: "insensitive" } },
      { phone: { contains: search, mode: "insensitive" } },
    ];
  }
  return whereClause;
};
