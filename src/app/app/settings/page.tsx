import { SettingsForm } from "@/components/client-widgets";
import { AppCard, PageHeader } from "@/components/ui";

export default function SettingsPage() { return <div className="page-stack"><PageHeader eyebrow="Settings" title="Store controls" description="Defaults are applied server-side and each storefront request is evaluated against the active merchant configuration." /><AppCard><SettingsForm /></AppCard></div>; }
