import type { Config } from "tailwindcss";

const config: Config = {
    content: [
        "./pages/**/*.{js,ts,jsx,tsx,mdx}",
        "./components/**/*.{js,ts,jsx,tsx,mdx}",
        "./app/**/*.{js,ts,jsx,tsx,mdx}",
    ],
    theme: {
        extend: {
            colors: {
                background: "var(--background)",
                foreground: "var(--foreground)",
                brand: {
                    primary: "#5DBAAA",
                    secondary: "#3D9E8F",
                    accent1: "#66BB6A",
                    accent2: "#42A5F5",
                },
            },
            fontFamily: {
                sans: ['var(--font-outfit)'],
            }
        },
    },
    plugins: [],
};
export default config;
