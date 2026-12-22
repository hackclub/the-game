import Layout from "@/layouts/layout";
import AnnouncementForm from "@/components/admin/announcements/AnnouncementForm";
import type { DbAnnouncement } from "@/interfaces/announcement";

export default function EditAnnouncement({ announcement }: { announcement: DbAnnouncement }) {
  return (
    <Layout>
      <h1 className="mb-6 text-3xl font-bold">Edit Announcement</h1>
      <AnnouncementForm announcement={announcement} />
    </Layout>
  );
}
