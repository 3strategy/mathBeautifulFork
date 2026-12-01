export function jekyllPath(path: string) {
  return import.meta.env.BASE_URL.replace(/\/labs\/?$/, '') + path;
}
