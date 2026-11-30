Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033881;
	b=Yrn2/TfjFXFBLu1yh64cyy/MdtanreIAl+mpAUA40y0TJmLCyu95kfdSwMFvLVz2RKwB
	 Ab46fIQXaG4sdRiVjS4l72yOiKRShuMbxkiCh3DT+NCkWQw+kclzBk1Rd3COoc6Syk6eY
	 2SSMdUbntIADGsC/a7ALctxTMwAX1RY5LcYBV27lUZr7/iu+qB4XjbcFBPVyhsa6+rMYC
	 BW8sG6ulEkltOoUc0vV4RR5lc+VC/P3fT4Dy+I8gNtcbLn+Uh2QjkCWNP67T7WiK7128J
	 tnCMxgdNbsfc0ewcHeua69CooufFrOktY3vi14ne/ArLZWEofaGR6TCc0DJMSIiFM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=krUXzY4APFeIV7lt6MdrSTpuLFm4dQN6E4IIILYBSnY=;
	b=075xQVNZmHXTkI9brm1GuN2t2NOr0Us8sGJg9qmX4FEotPK6i2rUCMz+dc5vc7N838SH
	 8F8qCW6q2TnoVyEZQkZlgFB3F/O71kMPUROqv3SgyKBExh0mW/sgQ6WoPcEcOl5JJNDCY
	 NiFSsdrf3y5Y8Hk4Y5kUwSHKdJlmq32I2m7Uzv3MDDjY1zT1XLI+PDUQBpR3AQ9IphCbE
	 cWeVjripgiLY4T9zBgn56f+ZKYA7c6YmkXryqCIa9eMTvLseNgoWhsANbx6/jQfM6xdjY
	 6E2m76VMO04X8+Jpgi1I9mnZWYIW+svwUYvEWSqAp0+3bQQkNkCExJIffSx1MtyM5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cuxn90Ee;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD5960A2606
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 10:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD5960A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cuxn90Ee
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb68d624baso66930675e9.2
        for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 02:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796033879; x=1796638679; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krUXzY4APFeIV7lt6MdrSTpuLFm4dQN6E4IIILYBSnY=;
        b=cuxn90EepkDUgBPmDAsbarHAGhtjrDeyCXkzDU3OABx7NRWXwRiB84T18fAsDTIKgC
         Sa+9rKk/vvGlnn2aP2PwsSF6AvDnfhj+mfDrdG8aF4WVimlugzkMahIkpwLaNX+fs7/S
         rN4FSn33iG2Kcf8t2X2L2xSTvpYIhnK4OTF2VwF6utnm4PPKsheyDZQSHCxyFHg4KHhN
         ncM/LrGWLNfuFFSrNplzGpxOHKuWAvZVdUUZBUA6BAIw3BYMtrD8fwgppZlN2zyzHBA1
         +SE0Q2P4Q48XyhWUU93NivtnLxXKi33u+zeqHTajzIUuLYVTDicgQxdcyYNFZzcO5lcX
         5SDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033879; x=1796638679;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krUXzY4APFeIV7lt6MdrSTpuLFm4dQN6E4IIILYBSnY=;
        b=fHzkJ1VfONdQ+HtwQ8Mxb5uEbtHle+KOGCltRWbrPupB9mhjPHZhsgF8/MAdrjid+K
         ysdd7vS1sDDuYQTBQTuPFCienz66bK6PnGSvdxTwv1TFI4z4hhSIE3Ka4rPbSA0FG0s3
         18gcgL1qgfmZJ/Ts2LnNTL2nF6rRxjXmtl6BM2gtPmUKqQyseuRjE9RItHFxwcsvBVsS
         gH9LP4GifYU51tuRL+uxLzUkT9W1rvfkOMQIdvgVItXZ+0gYGqsegaUIe46iBakPbADl
         0P/JZIuQfGH/e+0GWbqR+8zc7o7l0AtLuxYPucn/AfR6Rp1d+sJtilGzV/k7SvBydkxp
         X7zA==
X-Forwarded-Encrypted: i=1; AL+hErF+q+XGFeDZb5WtdkFYSfl5Kv/7yNf45b7OglzaVP5Dpg7gvH/mTtpoR9KvFu0LgjggUKnISQSGmg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pFvdqR4CJTAnWivxaU6XY9sohIRiTK/5ZM7COXUxv/dZz1ZQ4
	948sS0UNXbzJ0E0r98JvpdxzyiCGu4g/E1BmKSdivdj7qETXvop3acNjs57kYHeoDlIE/T84Ata
	FjM3lhljwogjwELizVg==
X-Received: from wmbgx14.prod.google.com ([2002:a05:600c:858e:b0:4bb:52ec:7054])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id 5b1f17b1804b1-4bb88816b2bmr706820665e9.27.1796033878966;
 Mon, 30 Nov 2026 02:17:58 -0800 (PST)
Date: Mon, 30 Nov 2026 10:17:45 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4536; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=TVVMsq8QT8wh+kwTM2OE5GBCixlrZJgijuZUjiakCyE=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrDU1Sr7s9m926fgf2lZIs4wlHLcRJ0nHNvFBT5
 8wAZKxOz/mJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaw1NUgAKCRAEWL7uWMY5
 RgH+EACtvtxn1B4MaqyNojk4Y9SDKwo5kNmeM3xRwxBM9vn8cC4ry75ltOQvWgvyui7B5QiaGX+
 GUwTTN74l1H07ndzQKcKnQiw/u+U7yOPLDzoMLhACjp+8NGD4ECHeQi7qbUd20ifNe4Z0bWZxok
 OKy4lGHgtLA+1rjwyg5n15HBCOjlc/iTIPYiJ3tW53Tej1XlvQ6zJvBcb9Fqzc1kz6fS9wM2vr0
 5OaGGH+1qDaZW3L6L7SG5Z/5M+K5sG53jAD+S85cKi8SX/yc5wwVGC8eFwr0J0BziUhgteZ4Sfe
 8lVYRhPUOYu/WoiaBUDyYwsKZ5jctTxrB4fVkzaaWF7y0e8LqdoMjfx4b8Aw6SJmNpk4xJ3a1Vk
 EfIzqs6ccJd2gfywsgymf+aRxMpS2vRf2TJVZ4KSisjXaJ5t014e8OYg0rPImv1Kc96xOuNCoPC
 IPNnuhzxo/WvrRacKvuIGeX6e1oy9bsifVbNB4hk4dxjPX/XohheU1IzqzIfuDdg7LPT2jdvAfw
 Qi1ig4nXsm/D5opwMHSUe74pOgZtSD/ohpncUyz7TCeFZwyovjYyTna8UWp+hlgaeh/8hKjJayw
 qZMx4NtKRUo2ii2Hmk6qL6a3NBoOA2A6kSEwKbPnbbl9NEVW8dkzT9VfXkNEF11g08KP+DjFYTC O2cJm20KB3+WS1Q==
X-Mailer: b4 0.14.3
Message-ID: <20261130-drm-ioctl-return-i32-v1-2-2134e8274300@google.com>
Subject: [PATCH 2/2] rust: drm: ioctl: document declare_drm_ioctls! arguments
 and assertions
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

The documentation for `declare_drm_ioctls!` is currently quite
incomplete, and the assertions do not provide a easily readable error
message. Thus update the docs and assertions to better document how to
create drm ioctls.

This came up while I was teaching my Rust for Linux course.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/drm/ioctl.rs | 52 ++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 42 insertions(+), 10 deletions(-)

diff --git a/rust/kernel/drm/ioctl.rs b/rust/kernel/drm/ioctl.rs
index b2e7244bd5c0..d6a5a560824a 100644
--- a/rust/kernel/drm/ioctl.rs
+++ b/rust/kernel/drm/ioctl.rs
@@ -90,17 +90,43 @@ pub const fn __dev_ctx_cast<T: crate::drm::Driver>(
 ///
 /// `(ioctl_number, argument_type, flags, user_callback),`
 ///
-/// `argument_type` is the type name within the `bindings` crate.
-/// `user_callback` should have the following prototype:
+/// where:
+///
+/// - `ioctl_number` is the ioctl name without the `DRM_IOCTL_` prefix; the macro prepends
+///   `DRM_IOCTL_` and looks up the resulting constant in the uapi header (the header must be
+///   included in `rust/uapi/uapi_helper.h`). Entries must be listed in ascending order with no
+///   gaps.
+/// - `argument_type` is the type name of the ioctl argument struct within `uapi`. Its size must
+///   match the size encoded in the ioctl number.
+/// - `flags` is a bitmask of DRM ioctl flags such as [`AUTH`](crate::drm::ioctl::AUTH),
+///   [`MASTER`](crate::drm::ioctl::MASTER), [`ROOT_ONLY`](crate::drm::ioctl::ROOT_ONLY), or
+///   [`RENDER_ALLOW`](crate::drm::ioctl::RENDER_ALLOW).
+/// - `user_callback` is the handler function, which should have the following prototype:
 ///
 /// ```ignore
-/// fn foo(device: &kernel::drm::Device<Self, kernel::drm::Registered>,
-///        reg_data: &Self::RegistrationData<'_>,
-///        data: &mut uapi::argument_type,
-///        file: &kernel::drm::File<Self>,
+/// fn foo(
+///     device: &kernel::drm::Device<Self, kernel::drm::Registered>,
+///     reg_data: &Self::RegistrationData<'_>,
+///     data: &mut uapi::argument_type,
+///     file: &kernel::drm::File<Self>,
 /// ) -> Result<i32>
 /// ```
-/// where `Self` is the drm::drv::Driver implementation these ioctls are being declared within.
+///
+/// where `Self` is the [`drm::Driver`](crate::drm::Driver) implementation these ioctls are being
+/// declared within. The callback receives four arguments:
+///
+/// - `device`: the registered [`drm::Device`](crate::drm::Device) on which the ioctl was invoked.
+/// - `reg_data`: the driver's [`RegistrationData`](crate::drm::Driver::RegistrationData) provided
+///   when the device was registered.
+/// - `data`: a mutable reference to the ioctl argument struct copied from userspace (or
+///   zero-initialized when the ioctl has no input). This parameter is always `&mut` regardless of
+///   the ioctl direction, even for write-only (`DRM_IOW`) ioctls; modifications are only copied
+///   back to userspace when the ioctl command includes `DRM_IOR` or `DRM_IOWR`.
+/// - `file`: the [`drm::File`](crate::drm::File) representing the open file descriptor on which
+///   the ioctl was called.
+///
+/// Returning `Ok(val)` returns `val` as the `ioctl(2)` return value (typically `0`), whereas
+/// `Err(err)` returns the corresponding negative errno.
 ///
 /// # Examples
 ///
@@ -121,9 +147,15 @@ macro_rules! declare_drm_ioctls {
                 // and that the size of the specified type is correct.
                 $(
                     let cmd: u32 = $crate::macros::concat_idents!(DRM_IOCTL_, $cmd);
-                    ::core::assert!(i == $crate::ioctl::_IOC_NR(cmd));
-                    ::core::assert!(core::mem::size_of::<$crate::uapi::$struct>() ==
-                                    $crate::ioctl::_IOC_SIZE(cmd));
+                    ::core::assert!(
+                        i == $crate::ioctl::_IOC_NR(cmd),
+                        "DRM ioctls must be listed in order starting from DRM_COMMAND_BASE with no gaps"
+                    );
+                    ::core::assert!(
+                        ::core::mem::size_of::<$crate::uapi::$struct>() ==
+                            $crate::ioctl::_IOC_SIZE(cmd),
+                        "DRM ioctl argument type size does not match ioctl command size"
+                    );
                     let i: u32 = i + 1;
                 )*
             };

-- 
2.56.1.839.g22a8290db9-goog

