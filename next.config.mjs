/** @type {import('next').NextConfig} */
const nextConfig = {
  output: "standalone",
  reactCompiler: true,

  allowedDevOrigins: [
    "https://grunge-mourner-numbness.ngrok-free.dev",
  ],
};

export default nextConfig;
