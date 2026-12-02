Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236642;
	b=iUnsqshcJbX4/deZ3vl9PkKXhEeKogsBqe8u1c/m8vLy38k7WDQaIm88c2g7g2Yh4nBY
	 lgmVypxYUaMWLec6hxa/jC5922uYAJnooLBe+F8o94YJFTEoBSFTHZUYXJFiv6AtaQJF/
	 8DRVfQzM8rVnCLtgqUP0yesLzn/g8SM4OHYzUWhE0+/gktY6vE0gRjGpSWDugQJ8jx4Me
	 NaA05G9m49MNE+bRcYjFiVH0aOT5AvWnPJFtGu9jb2yKRcxqXh/nb6Wcq1xEfm29tzWt7
	 uO+bxh6jEKCbxTak8sG6yXjNV5sxhbDDvN9DlUr49yEEOAD2bRpu0xjjqlwVUU2VCLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236642;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=O7Wi1etGNUVIdurKEPzA6gorENn4qVeeea4blBWClKE=;
	b=4C3bFKd/g9orQ4nbDEEwoCZKc49yOPSuYmzGFRlDFheQUwpp4Iqk1D1fzFPbKaunNpBw
	 wQUmHPZmUIcgTI4DFzilSYIG28jJLVPLK0N/7KBNmhie3ActKzlZhDfpDXhEK3PrD/L7X
	 s0oCRA7ZzQSUFOhafrTk+CY6bw91C2M88IGjmz809d4n8nTRly0sGdvszuS+gzMVFB2Jj
	 eyogrHt70IDlMgYBNJ9Yxq7eurFZ+thrkCy2EGLRn5YFBUR2UjUQfuuA7U23wwDO9CQUX
	 wavy1v21bKQgoOwkRHNnzzAvu6OwBn18KENiD2HLwojvPPCDxkElFJFAQeAMMT1Tr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=x6L4I1F6;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45B6606A699
	for <nova-gpu@lists.linux.dev>; Wed,  2 Dec 2026 18:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45B6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=x6L4I1F6
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfmhC73T5z8v6V;
	Wed, 02 Dec 2026 19:37:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796236636;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O7Wi1etGNUVIdurKEPzA6gorENn4qVeeea4blBWClKE=;
	b=x6L4I1F69onfpBz4uVdRQCDyiws/ZU91gW8FrHi8NPV4FlfmRNdwyBtmHNwk45Rb6bZGRt
	qT7xCUiw66hRqJxnhMLFJLcLjxPZQRGxNPJ6lK2qDhKP84DuXu6MiKp0YveXqyRkGgLZ2n
	BGK+Dwjw+LOQaWKDOxReLuPuLfiSmUu7vTE2sTp6Ue1EEM61rmbKSghZIbIRRTYbZ4HT5R
	dE9lFXo/xxE7xvj8AS75oj6YGb45AXz2I77X9yNaEYN4n38cUZvGw+8kAxkfiGHJYO08ue
	XXLoqp+JCJeERn9KPNYGDAjLM+XNFXe5OCbsBlqbJKrCJw2zSzJP6s0tnGoTPw==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Wed, 02 Dec 2026 19:37:04 +0100
Subject: [PATCH v5 4/7] PCI: Add QEMU vendor ID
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
Message-Id: <20261202-b4-rust-pci-edu-driver-v5-4-f7d23d6dbe20@mailbox.org>
References: <20261202-b4-rust-pci-edu-driver-v5-0-f7d23d6dbe20@mailbox.org>
In-Reply-To: <20261202-b4-rust-pci-edu-driver-v5-0-f7d23d6dbe20@mailbox.org>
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
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Lucas Costa <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796236624; l=1050;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=AhjbnhWED9YTAm36AFg3tiJVQOaIEb7KUxSljsy47ZQ=;
 b=dUBTK7ZQ2NLsm7kbRErjS1/9Jdj2LVrd3MyJYYXxHMCUu9261WOGVjmHlb6KQ7rINJSXpJXpD
 5h37fNYvxyzCbzo02cYSiJnPfdiMxpWKVPLLStL+8XXd0+Z4jfkg2MV
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-ID: abd32d3a472763ce323
X-MBO-RS-META: rbmmweh688eka56yeztgez5of1muy5ao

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
index 030c86dd6d67..cf384fd96f6a 100644
--- a/include/linux/pci_ids.h
+++ b/include/linux/pci_ids.h
@@ -1754,6 +1754,8 @@
 #define PCI_DEVICE_ID_3DFX_VOODOO3	0x0005
 #define PCI_DEVICE_ID_3DFX_VOODOO5	0x0009
 
+#define PCI_VENDOR_ID_QEMU		0x1234
+
 #define PCI_VENDOR_ID_AVM		0x1244
 #define PCI_DEVICE_ID_AVM_B1		0x0700
 #define PCI_DEVICE_ID_AVM_C4		0x0800

-- 
2.54.0

