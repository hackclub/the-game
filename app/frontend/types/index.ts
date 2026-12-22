import type { PrivateUser } from "@/interfaces/user";

type Flash = {
  notice?: string;
  alert?: string;
};

export type SharedProps = {
  flash: Flash;
  user: PrivateUser;
};
