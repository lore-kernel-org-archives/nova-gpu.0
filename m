Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497856;
	b=B/WzwYvXKwwh7uqFDUFA9AJoYqNJ+dcNhmC/PECouquuzqDIKfTknfyXZRlH/KX64b/I
	 PlDCBEFu/A178ZN/09y3Q0Y+iGABhXrwZphFhCQa5PyR0N71mIMdgYfaF8rxADW6RNbB3
	 iariRxAD1hjL5+4y2tec5BxC4TVyqavmuDvh8NW2hYkVFici7o2+RvM9BdoQCQx3TJth/
	 imuPIzcQGhOhi8spsd59Ahq1Q7b4QF5w0Zyl5K2dBA0jMfwKAZwuwBXJ5gsMegXsYw0wT
	 VKI5cn1aDa6cn05cRMQJEUVOAmyok09I0Vb/pSAtEmmm5pH+fk+SHcV5Sw0QNUIggEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497856;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=ANfXqq5PxifcULQ54m1M9nDJ2L85Yi1xOTky8TVe3p8=;
	b=NlA6+x8pkgeVlvAgR9j0pKEOYGkEjQA6L6xMzVTYk93DkznL2dcdA4HZ4LJL18PE9z3l
	 ALFkSKGr9E+vpqzUIYB7/BtVxMDZwtrQFWSEzJziXeN+LGpxxr/EouhoGrrTm2U08E+O0
	 Gu8IUESU8Az//82Jwqhqo91t4vc0L24S5BR+931hMeeZ+oYN+uis98M1XXvorHxJsyoA9
	 DBvMV2twJCn4eN6m+06SGimZo2LyScY4mFS5f8qZlgrdwnsDj2kk2ryoEnAwQnRGcpZHZ
	 WFIrvZk00/FRrOyzAHkNxvU5SI+WkDu/LkmVObOohMFU7nDD5UsP2qaeTcD4O/kCMKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=N80IrNuV;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFE7606A6AF
	for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 22:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFE7606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=N80IrNuV
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jyrx86SgMz8vjP;
	Mon, 28 Dec 2026 23:44:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798497852;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ANfXqq5PxifcULQ54m1M9nDJ2L85Yi1xOTky8TVe3p8=;
	b=N80IrNuVNq8QxhSxz3yJZ4kiQGhxCCvHOGDZtf03sCiDPw2qUWXiokJGUQaxl6Y8NwaqI3
	yy7q3rrDmOw8jryN2kcrLiuXHSHFePpMIfkV01y5qOsIn+ue86nc2LwPYeiVm4LkgNcltQ
	IBNuvDGUvRmr3RHL0xypEqIuJ4w5E0HmAlcNlxegiBGRO4yf/lNcGHtYA82qvbOWDBns4U
	4D3G74Hef5l4J8KhUsNCZ3E2clGzCKz82PVqpGV0lHKBrgJDc1dn46HvKP+hcKf/d9bPQh
	//s8/B8LD5/+rqRYud66jAkUo+qbTVSLI0B4uEFi7NOMyGGdUCnW/tB6o4NK7Q==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Mon, 28 Dec 2026 23:44:02 +0100
Subject: [PATCH v6 4/7] PCI: Add QEMU vendor ID
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-rust-pci-edu-driver-v6-4-b865661fb8b2@mailbox.org>
References: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
To: Danilo Krummrich <dakr@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Lyude Paul <lyude.paul@maintainer.cc>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Lucas Costa <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798497844; l=1050;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=GPKBZRR6EqHt8MvspyZWFrhlCpVB3UsoScs25mdi7HE=;
 b=oE976joRkJFv8U16XZ3h8HprXdn9bT6gxcMwFbCsmHnxPqGQb++7F1qyNVL9xg55eKA7w2Nat
 hl1o5tU1LIZDELQf8iOdFtB8JkzyNgKZ1AEZyYGPPau8kuZrbb6fJGq
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-ID: 02488a3715235472dde
X-MBO-RS-META: xg3m5oh1b38fsnk9fh1xt77d6tqxx9ku

QEMU's emulated PCI devices that predate its Red Hat vendor IDs (stdvga,
bochs-display, edu) use vendor ID 0x1234. It is not registered with
PCI-SIG, but it is a de-facto QEMU ID matched by more than one driver:
`drivers/gpu/drm/tiny/bochs.c` open-codes it, and the Rust EDU sample
needs it too.

Add `PCI_VENDOR_ID_QEMU` so these drivers can share the definition.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Suggested-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 include/linux/pci_ids.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
index 0d02251843e3..6e9498a85dac 100644
--- a/include/linux/pci_ids.h
+++ b/include/linux/pci_ids.h
@@ -1755,6 +1755,8 @@
 #define PCI_DEVICE_ID_3DFX_VOODOO3	0x0005
 #define PCI_DEVICE_ID_3DFX_VOODOO5	0x0009
 
+#define PCI_VENDOR_ID_QEMU		0x1234
+
 #define PCI_VENDOR_ID_AVM		0x1244
 #define PCI_DEVICE_ID_AVM_B1		0x0700
 #define PCI_DEVICE_ID_AVM_C4		0x0800

-- 
2.56.1

