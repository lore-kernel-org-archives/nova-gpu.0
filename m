Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419371;
	b=dmyOwgP6a6o63DAPOWEgGZ8OGzBANjxbbLRmFdbwxuqGLEI2Z67sYs4GtNgKc6mCf+Oi
	 jq0shPh7XhHcBSAJejqBHbXqZIl6YpJ3VGcHJAZjJhxS9J44pxv2WpWqJG5rURoslKQ7u
	 Bry/2OkIBGt0cT0mMppTLi1jvCBCQW0UcB94wTodMDr2kKAgsvdXz9KiBoR47mJm8xX/7
	 Su6GnVeTUr/d995WeV7EMsc8OJiL/9GT3920Lw0ylxb8UahrR8EjBinb6nDlAQjQQq+RZ
	 mQ6dkBdGrQkUIlJ6tKVfnjucP/V6GZoJvMnI4qDd6S2MAZWs95lwLElfKz6Y1VeRVag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419371;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=;
	b=40PmRht/oCr6i/St8mgtS1EpPRbakJkDJ1naYWx3usnEgveodV8LzBpUHxPf68wQTr+g
	 2LZW8/NL3OVKQ0Nrwdv11Wb4kPrMlmdnz/R2AjfiKpyeNnDmKMTqhBXUE0DxacmK3C25N
	 WGs6Se5BPdrVtnYFDGf2QgIKEZ730kAM9Gl2ors8PdtcAZ/VqhU73eBPmWTwUgmO6Cxwt
	 bv6prUXf0efitUtEAqU3/SlxnYanlcE1JAMF0+e4RYG0R2w5/vLU9AUFTNiA6XtF+I15L
	 WAbkdcF0H10djZvN3Ud9LIbUpBFcNY/z7x8h4tZAUL3u7jdsKyi6LNBTdGbintKX+Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="UtI/T+yG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7E0606A32C
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 21:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7E0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=UtI/T+yG
ARC-Seal: i=1; a=rsa-sha256; t=1796419343; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CR7Y3J0vAOM+m+PDHt7HYQ0th+nIOO2xi+RgdSMlI2JrvAFruu8Ssv7XuoZHU0hUy8be4zVpsYZkR+4e1a1cy+sOtCUnBlUwuknritsG/7EMtdBWbZBLWTeRfgwaiUkOcO8TtsOz3yYuP/Nc8FLizyK/S8I356T9P7OobRFROBk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796419343; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=; 
	b=nNo2psFIojXtlgn7RDt/X1w65R039U+kGOXWBtKJ/XbIbh0WLyWcL9ErXN6v8ptp+DOY9ntPdpNdSNZEd7RAj8tR9yO3HhtQzhqblkEBccis3BLsMX6jnuQXrDvWkNlXNs/MsTcX45Svll2NmM/rjnXkerGXIfmEXftqOmKl4Q4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=UtI/T+yGgGPZ9/HB3OpgWFPqTmOCRHe0NcJRfcpKPspjDfRaWfs4znElm+pCR4wiIMhsu6j+A4y7lBApAs9C+4/4zWM9PMTeeAnfTrQAJL5LvVKI5lMFVbZnl1oTiFTWHqTNx+5TdMsEm8noyqV9+5j1XGYW+ILJNQfcbwl9OnM=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796419340277463.0298808877568;
	Fri, 4 Dec 2026 13:22:20 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
Date: Fri, 4 Dec 2026 18:22:00 -0300
Cc: Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Sami Tolvanen <samitolvanen@google.com>,
 Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 nova-gpu@lists.linux.dev,
 stable+noautosel@kernel.org,
 Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Transfer-Encoding: 7bit
Message-Id: <5D7E53C0-9FBA-4F8B-871A-AAFACE4901BA@collabora.com>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
To: Janne Grunau <j@jannau.net>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
