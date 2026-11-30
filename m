Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033878;
	b=ZXHsrlH2XaQVeDGjJ4eA3Lwer9Iop+kSvQ1rcHJ/7zCfXRuzOPLAXscK7PGzBt7sejTl
	 WO5PAKBO+2mA8UqhOnAUBQy0ZBINgBxycnFtQlyne+xDWgn0W70i28DmJAbk73+On1UI+
	 7KsViMj+qPt1QAe7t32D0IJto973V0IPms47lZ2SEgVfMqFK8aqoeg1vPCK6v7bOQuusg
	 j1TkjJvAhV9lrfYC4FKRKp6r+bcjoJABW+L2Ygg18nuYhWW67zxvtGhEsmvoXxxAsfdee
	 b1jeKxLnVRklkDg0GmJ0HbSpltGzKbt5i8s7Aoj87q9EtxQYPlFGZvZ8difJY+DJGEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
	b=XnAKRkyAF9w0SlYOXQpAi62xZoYJF21nejPclhu1Kp1ZF+M/DtBTfIXrxkj3hPfjXuGf
	 gGh+VK/iIIzuRdQ4/OrNJwZssBQ6u5aldpfmmP67SKbHj/vXTCNdRq369c4AtCd/L+U4/
	 gMBSySzK8rhQsem8NP6JV3gc38tQpXV+Z3126QEIyCQeHE24MwZCRh1ecBl9cYXl1Byzv
	 ib9Av5oOzqVEOSEiWVR+SxVnAmN5Sbw4+EgBca4RfPj5ZnbNT5bx8QY1VE9vB19DHSlgE
	 P7/t1J+TM2tBaDj2bCJ94J4KOB7SxanHc9WFe/HdK6hi2K1DmqLYw5POfg5BafqcslQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kRXcJW2c;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DB4606A6AB
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 10:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DB4606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kRXcJW2c
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so6179153f8f.1
        for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 02:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796033876; x=1796638676; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
        b=kRXcJW2cqIH+0mK02aKrhWn4OoqSoEY19aW18GApPj+V/TGmgwJDuMdIBym6+Xj1HG
         mqre6BZSUfZ+5+P52mR/iXEoE5c1PT/TMVRYSFp0Lwr0L7SHuXTC0xTh1Y4Iol8wye2P
         jQ0VhspiJhcvGgP8XP/ftYfhImkneDAkC7no5QKJrckG+HQoQu5YRcKvbz/Rv6l8DKKg
         EM4C0h884bFlmDl8L4HiooA3Ob0Nuivlqp29ZcX2RXeHemOyKT69ewv2UeCIH5ERkV8U
         T8rEQuL/FvfACJ/nirJuUCGe92ML24Y6sN+j2eNH3tAO2/jR8Xb0VJCP2azu/GM+0Wcw
         Mf8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033876; x=1796638676;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
        b=UCv5KkFl2h3tzPZ32YoXZDfdddoskBaR8+dh99eKfaKdn7hKb8Lffl9FeoRCiW7UvW
         YvsIt6H2Zcb09gEFuy9KPNmODC18k5QAZylAYtdKjZqdnOeFaiAqqwfyzdyc6bxC4jtN
         P4HJTgOhKhnPf/BVChwz7SGRP3dvu9jCAzhQqpLovJqaUz7n7qxGz9S6qyf1YzOMDb0q
         iAsDZZKBUujYdTfwwRwzEJtPi7e2a7DDmZ+jwymywVa15gzpJoUSKrYUSqNqE3ZargDc
         62lH2H2sbTqT56XYmeWyeJpypotx3Ub+QJJH/DnYSZkmen1Y5x76pzwIh4fFt6zcXTFv
         A6kw==
X-Forwarded-Encrypted: i=1; AL+hErFW+gOpkaPyI3NP4ltyCWskUM6FShjlaCj83pcdfkLMQWO15b+qbgOuWyULSJ2TlbbFmOqXz9KqxA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8kGIIYQ5lf3v2OiwQeSom/7BL82tXP7Q2+vZD66uzgLhHRvLb7
	jeyH2I3RQuykuvWFZrRrKhKf4ohon0lHiorojZf/8dXY7UHhT1zK/2hC45QDfGoz75AGLhXMmw9
	HhYW1Z8WjF+z41mGM4A==
X-Received: from wrup12.prod.google.com ([2002:a5d:638c:0:b0:4b8:ac9c:7ce7])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e00f:0:20b0:48e:932:aefa with SMTP id ffacd0b85a97d-4abb27268e7mr45609103f8f.26.1796033875788;
 Mon, 30 Nov 2026 02:17:55 -0800 (PST)
Date: Mon, 30 Nov 2026 10:17:43 +0000
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAEhNDWsC/x3MTQ5AQAxA4atI15qYIYqriIWfoglDOohE3N3E8
 lu894BnFfZQRQ8oX+JlcwEmjqCfWzcxyhAMNrG5MZZw0BVl648FlY9THUpqMaOioC4lyssRQro rj3L/27p53w+2aa5pZgAAAA==
X-Change-Id: 20261127-drm-ioctl-return-i32-47887b37769f
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=732; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=5YO3Hmn7yp44keQzosdPN9wwDPvLioxy7aEJaJF5sUQ=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrDU1OaP2QTx2P+EpReErd3K2NMr/XqbC5XlRSQ
 SDOQsZle9KJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaw1NTgAKCRAEWL7uWMY5
 Rue8D/9DlK8EyFjCtBXZ5yhhhKqbXxtXfVL7ZtEt6zDM6y643lsTssJyRgvgLKyFdBn5eusmxrH
 hsWWu7oLonC16826xTC7YJgd3Tz0Li/wJLVcJpN26Yc99wMpslsKUUlS7pz58uzy4REfdqSpaw4
 M16jXuxRKIpZ26EBSWk1tBkJWYx5eo/55WREDVYXFgG7l24/DyPBTO2CUgcCsZuwhMPlXCFBwnh
 /2IdUEph3gWoR5mUtDxZ2ckZo0jthnEk7P2iDxaAkwMDwu0Z4y06rZH7BH+2H8mh0ldQk+IURl/
 nJJZq9grlJQ0fThtwIEv5PEmWt3ANVpPhohkY3Hjqgsv2jb7n5HSi/46DEmYIMPQwiTHtCVSFcy
 Vv39bD5DAZ38B7yRVTEqddFoolTQ+OF3/T9+DXb7fel2vz+Wihb6lo4W2re2HewTH6RVUWnG2Ng
 shc/4DF4kIOB1iRs9sJSl7fH14kNRQhBDspHxmlnDY1RdGfGDlef01ZBJJhtElQhKJd9qZww6TF
 tou6CPsKq2Li1C6gu/hjYbnx0XC2KU87FHISRw8VvpKqcxBKd2mkTRxew7NATqvKddOa92SvuDX
 AzvpPxwhsi+hWaUoKO/M8RCn+WKQ0pCQgk6h6rnuqikwNlighmwpy7KMmuvbWRZCAMwazDeEFpm bNqk9zRKrrH/bEw==
X-Mailer: b4 0.14.3
Message-ID: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
Subject: [PATCH 0/2] rust: drm: ioctl: make DRM ioctls easier to understand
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

Two small improvements to `declare_drm_ioctls!` motivated by questions
and feedback from teaching my Rust for Linux course.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Alice Ryhl (2):
      rust: drm: ioctl: return Result<i32> from ioctl handlers
      rust: drm: ioctl: document declare_drm_ioctls! arguments and assertions

 drivers/gpu/drm/nova/file.rs |  6 ++---
 drivers/gpu/drm/tyr/file.rs  |  2 +-
 rust/kernel/drm/ioctl.rs     | 57 ++++++++++++++++++++++++++++++++++----------
 3 files changed, 48 insertions(+), 17 deletions(-)
---
base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
change-id: 20261127-drm-ioctl-return-i32-47887b37769f

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

