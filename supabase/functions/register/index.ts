// Creates an account for someone holding a valid invite code (FA-1, FA-3).
import { adminClient, corsHeaders, reply } from "../_shared/http.ts";

const codeError = "That invite code is not valid any more.";

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  const input = await request.json().catch(() => ({}));
  const code = String(input.code ?? "").toUpperCase();
  const email = String(input.email ?? "").trim();
  const password = String(input.password ?? "");
  const name = String(input.display_name ?? "").trim();
  const story = String(input.story ?? "").trim();

  // The app checks these too, but the server cannot trust the app.
  if (name.length < 2 || name.length > 30) {
    return reply({ error: "Use 2 to 30 characters for your username." }, 400);
  }
  if (story.length < 10 || story.length > 500) {
    return reply({ error: "Your story needs 10 to 500 characters." }, 400);
  }
  if (password.length < 8 || !/[A-Za-z]/.test(password) || !/[0-9]/.test(password)) {
    return reply({ error: "Use at least 8 characters with letters and numbers." }, 400);
  }

  const admin = adminClient();

  const { data: isValid } = await admin.rpc("verify_invite_code", { code });
  if (isValid !== true) return reply({ error: codeError }, 400);

  const { data, error } = await admin.auth.admin.createUser({
    email,
    password,
    email_confirm: true,
  });
  if (error) {
    const message = error.code === "email_exists"
      ? "An account with this email already exists."
      : "We could not create your account. Check your email and password.";
    return reply({ error: message }, 400);
  }

  const { error: profileError } = await admin.rpc("complete_registration", {
    invite: code,
    new_user: data.user.id,
    new_name: name,
    new_story: story,
  });
  if (profileError) {
    // Undo the account so the person can try again with the same code.
    await admin.auth.admin.deleteUser(data.user.id);
    const message = profileError.message.includes("invalid_code")
      ? codeError
      : "We could not create your account. Please try again.";
    return reply({ error: message }, 400);
  }

  return reply({ ok: true });
});
