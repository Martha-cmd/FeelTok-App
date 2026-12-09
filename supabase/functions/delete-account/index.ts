// Deletes the signed-in person's account. Their rows go with it (cascade).
import { adminClient, corsHeaders, reply } from "../_shared/http.ts";

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  const token = request.headers.get("Authorization")?.replace("Bearer ", "");
  const admin = adminClient();

  // Only the owner of a valid session can delete, and only their own account.
  const { data, error } = await admin.auth.getUser(token ?? "");
  if (error || !data.user) return reply({ error: "Please sign in again." }, 401);

  const { error: deleteError } = await admin.auth.admin.deleteUser(data.user.id);
  if (deleteError) {
    return reply({ error: "We could not delete your account. Please try again." }, 500);
  }
  return reply({ ok: true });
});
