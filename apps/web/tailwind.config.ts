import type { Config } from "tailwindcss";
const config: Config = {
  content: ["./src/**/*.{js,ts,jsx,tsx,mdx}"],
  theme: {
    extend: {
      colors: { nl: { black: "#111111", yellow: "#F5C400", white: "#F7F7F4" } },
      fontFamily: { sans: ["var(--font-sans)"], cond: ["var(--font-cond)"] },
    },
  },
  plugins: [],
};
export default config;
