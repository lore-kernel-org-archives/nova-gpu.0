Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033880;
	b=4evGSeeHmYaSVfRUOxhlftFlbmG6j5FGlsb+0R21J5A3R0MgX4rioQESlNYwfCnCnvB/
	 9mt8JZp1EJcFyh3M/n0CA+Gk8gmRHCHRmBnU3GkFcAm/mw3d6DrYA71WJhHZ/VbkfrbdV
	 XIa+FPw60VdKWC+8KejYeXPD62RpJFAga+XkBwyMMnDCWKn8QI7Mvg4TKjHD8bzfDW8RI
	 nOjmutNN/18pvBP5lmQ5hXj2nEj+4D0RlqvPKiRVFgD6PYR795vN7cTryOPpvqFezuNA1
	 5riDGEDpOLrM9npnKmnPVHaIJzZXqEAJraJeAXC7rMNoS84SO7qsePJJOaKGLURT3/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/B2otBkUYK3lYWrr78YJIlrs3ENGXOU2ZXpZflmEmW4=;
	b=4oCfBDvTQT2IzwleQOqrndWFjSCdkHnqOiKlVPwIvy3GwJ/vruNemP+ZBlHlnk+OXPoH
	 jWJZDNUeCI+b8U65U6mlhQfvDnTygCivh0u6bYTnwlsamMzcLW3tFOI7asDkDSP3J5N2q
	 XGHQFLDPSi+ldHHoKKExWHcbleOspMwIPDhrfKQU/Cua+foeF0I3WeKR6tAUD33QiPif5
	 0nvE01DNkTMLg5ET6kVVVsob4D+L9xu/6zcYqx6xPNCuRRUu83mw/OVwVZ0aWVhhHu8g4
	 BoSdRtn5hhAWplrPJgVCQceu5RYayiuwKd7su6N8HV4DjSZGfu34rYbnVk4bm2itzpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D64XjgxR;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D16660A2608
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 10:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D16660A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D64XjgxR
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so84461985e9.2
        for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 02:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796033877; x=1796638677; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/B2otBkUYK3lYWrr78YJIlrs3ENGXOU2ZXpZflmEmW4=;
        b=D64XjgxRaeTrN6UaWQZFiGHObgjzkc9Q1UsSOtpj7PyeGVBTEtsGAbxUBQL/YsK/82
         cvALu5LQ8qXuXNwqO1NF7Rn/kv1JTzNm7T6RA1ck5+icyGEpfcZco8I5guSEVArAV+Nx
         72XBGkooj84s0wnYNquZu54s6axhS2taWruf/lS+l77qSsdlVupLwtp1/Mupxtm7GbOi
         T4ozpSBFJDdZAfcK9MbGUMP4G33vh1fEU6UK/Qdj4gNuUjyhtMlUVP2DMWfU87U4Qnaz
         mKEXj+pfBY3tXpV+cNx/1ysItQxI9YXg1LgpDwT2O8AyV1EmTCzZq+BlZpDjS9F84PhA
         0zbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033877; x=1796638677;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/B2otBkUYK3lYWrr78YJIlrs3ENGXOU2ZXpZflmEmW4=;
        b=aUFPaG0Cc+k273jWyRfXMWJEE7D1vVM5K+Go/Z130LcQgPruzOBkHKkt7NzrVsnvGl
         50huj0hQJocPlGIBdCshJLutcWAw3mrCmt3UPnjZJaE33XW2abFZ3yNKRld0lI057K+9
         BkYFYhzDOhFKjKBJcE0hCeae2hPBY9/RNNALazeywETkpUp1Yg34fXP3T21guCAktWWJ
         PIkAxtGl3o4QDM5QkILftb/erv9DYgJs0hgxq/uk8p0jsSclKwhXK+2/yuJraA3vp/Sl
         oP7IkHwutPwD1w+uQJGusY3nuLOnx7MFM5g6JAH021Ct345c9sMolEG8wWFCt59mKIkM
         zuNQ==
X-Forwarded-Encrypted: i=1; AL+hErHcszEeBMSLeyS3wTu6Ans3gv79IvRjAsQDTtTQleENGQksNjKdz/Nrpx9xGZM08bUigzNCrn8S7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9tf3bPRnLNqs1UXl+0yvIvVeowCOVCdP9dK60T1h4yltLx+t9u
	RpaB3DKqWGJ7Bf75aC1xw4+miitjMB6nggVyLgPwEaNQdDYyiRUtVjvKkIfLSY6s9qpjjm69nA5
	+Ljl8JeiGNG39Gc9glA==
X-Received: from wrva18.prod.google.com ([2002:a5d:5712:0:b0:4b8:5e5b:92ea])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a08e:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bb887e0682mr676105935e9.4.1796033877370;
 Mon, 30 Nov 2026 02:17:57 -0800 (PST)
Date: Mon, 30 Nov 2026 10:17:44 +0000
In-Reply-To: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=4160; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=LVt2ZMfI9rZqyPhYRQ9+UYDqO2w8o9T0ByHGLfJcHPs=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrDU1S7ZdvXCiHkMwMeXfGW5P78xneQ9uIY9dRn
 k6xrIpKSqeJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaw1NUgAKCRAEWL7uWMY5
 RhYPD/4zu4236X4h1FZ/4nAnrSAIOqLWakP8IhjqGZ89BGZ/maWNAVOQ9fBWKt4n1CG5B32tAcB
 /dEDdzmmLoZTm6R6q/X2D4XqhTrs/AG8CGFRXNiQL+r/dCu8ZuE3eejYolBnrobUAcAHQEO59L4
 In5xVBqh1jOrWZdUDRDfKxO0Q30RGx47XFGKMnjaL8q8bvCSRzzTS8gOEq+TLBpi5SJhGuZg88I
 RldyrE2Vieb5ligEUzc6BG9ZpML9N8O+jQyvAxoTTAyzVrroCfmXE8hHEdyXQbeFEMTu4XI8NFo
 EXkXPlPrpFtIjG1fdAXhJMWY1sugZoCiAdN4BwUiCIj9G9ErknLuCjO6ht+ugcnej06k4O0X+Lc
 Y3JM2a/TZDtMx5jIEbCrn5lXr/zgcuNPv5HXDuc07yfwaF4WxO1BN6aVm2eO8AYvslESB2ayqgD
 mzdQWzFF/y/z9ayqOv2b/wisVLv4zZMqSlssn7iNss+Cz4PoEPxCvxl0LcgpNNcv5Smd/2/3UZe
 /sQYG8LztR5H26JsK+eQ695duWURzpcLzX17mM4AixApQsOjs+6Wz5kEQNEoW3HN/wly2dFQ6Ov
 j7OY+AQeUYIAvjl9iF/xfzzr5EIk+JctYOS/YbtKC1WomKuQlGN82+jt3XBeI0Q9QIyko0VNXRP LeM6a+PX/+qGsoQ==
X-Mailer: b4 0.14.3
Message-ID: <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
Subject: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, nova-gpu@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

Currently drm ioctl handlers return a Result<u32> where errors are
translated to negative numbers and values are converted to a
non-negative i32. The values above i32::MAX are considered erroronous
and mapped to -ERANGE.

While teaching the Rust for Linux course, we ended up discussing the
above after a student found it confusing and asked about this return
value. Of course, the students knew that the C side returns a signed
integer, so it's not clear what values about i32::MAX would mean.

Based on this discussion, I'm suggesting here that we change the return
value to Result<i32>. This means that there are two ways of returning a
negative value to userspace (either Err(err) or Ok(-x)), and that
userspace cannot distinguish whether the driver did one or the other.
But in the course, people generally thought this was less confusing.

Thus, change `declare_drm_ioctls!` and its in-tree handlers in `nova`
and `tyr` to return `Result<i32>`.

Note this matches miscdevice's ioctl API that already behaves like this.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/gpu/drm/nova/file.rs | 6 +++---
 drivers/gpu/drm/tyr/file.rs  | 2 +-
 rust/kernel/drm/ioctl.rs     | 5 ++---
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/nova/file.rs b/drivers/gpu/drm/nova/file.rs
index 8b800f821e2c..e001bd814764 100644
--- a/drivers/gpu/drm/nova/file.rs
+++ b/drivers/gpu/drm/nova/file.rs
@@ -117,7 +117,7 @@ pub(crate) fn gem_create(
         _reg_data: &DrmRegData<'_>,
         req: &mut uapi::drm_nova_gem_create,
         file: &drm::File<NovaDriver>,
-    ) -> Result<u32> {
+    ) -> Result<i32> {
         let obj = NovaObject::new(dev, req.size.try_into()?)?;
 
         req.handle = obj.create_handle(file)?;
@@ -131,7 +131,7 @@ pub(crate) fn gem_info(
         _reg_data: &DrmRegData<'_>,
         req: &mut uapi::drm_nova_gem_info,
         file: &drm::File<NovaDriver>,
-    ) -> Result<u32> {
+    ) -> Result<i32> {
         let bo = NovaObject::lookup_handle(file, req.handle)?;
 
         req.size = bo.size().try_into()?;
@@ -145,7 +145,7 @@ pub(crate) fn info(
         reg_data: &DrmRegData<'_>,
         info: &mut uapi::drm_nova_info,
         _file: &drm::File<NovaDriver>,
-    ) -> Result<u32> {
+    ) -> Result<i32> {
         match info.id {
             uapi::DRM_NOVA_INFO_GPU => write_info(info, GpuInfo::new(reg_data)?)?,
             _ => return Err(EINVAL),
diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
index 9030e535b7d0..f328f4706b5e 100644
--- a/drivers/gpu/drm/tyr/file.rs
+++ b/drivers/gpu/drm/tyr/file.rs
@@ -75,7 +75,7 @@ pub(crate) fn dev_query(
         reg_data: &TyrDrmRegistrationData<'_>,
         devquery: &mut uapi::drm_panthor_dev_query,
         _file: &TyrDrmFile,
-    ) -> Result<u32> {
+    ) -> Result<i32> {
         if devquery.pointer == 0 {
             match devquery.type_ {
                 uapi::drm_panthor_dev_query_type_DRM_PANTHOR_DEV_QUERY_GPU_INFO => {
diff --git a/rust/kernel/drm/ioctl.rs b/rust/kernel/drm/ioctl.rs
index 0ed7dfaac851..b2e7244bd5c0 100644
--- a/rust/kernel/drm/ioctl.rs
+++ b/rust/kernel/drm/ioctl.rs
@@ -98,7 +98,7 @@ pub const fn __dev_ctx_cast<T: crate::drm::Driver>(
 ///        reg_data: &Self::RegistrationData<'_>,
 ///        data: &mut uapi::argument_type,
 ///        file: &kernel::drm::File<Self>,
-/// ) -> Result<u32>
+/// ) -> Result<i32>
 /// ```
 /// where `Self` is the drm::drv::Driver implementation these ioctls are being declared within.
 ///
@@ -201,8 +201,7 @@ macro_rules! declare_drm_ioctls {
                                 $func(&*guard, reg_data, data, file)
                             }) {
                                 Err(e) => e.to_errno(),
-                                Ok(i) => i.try_into()
-                                            .unwrap_or($crate::error::code::ERANGE.to_errno()),
+                                Ok(i) => i,
                             }
                         }
                         Some($cmd)

-- 
2.56.1.839.g22a8290db9-goog

