Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419031;
	b=KA5kehFcbKIFx4us0TnKCLiRLzA9PD0CSeDM65tHfuinCr5G1KNc7njEPSsk90glG4Xk
	 rj/K/AxRcZwsS1eInf1Fz+/CgxihXsky6f8yN8cBv8+wA45Qr7BeY8FCcs+2AKGDDY7kg
	 NDlCof9z9uP9zQnxIus6/zgI09pgfnq3nIJ6bhydSLrV5MYa4es8AsUez3mFiPBDUalI9
	 WZKhS4moPJ3o1joH9LvlM/5zpxKbubopLvHly0WMBEkPQAWq9Zz9+qeEcEkM+5OPF7t+s
	 SEMtau5VI4XV6ushRbAGYpI1kFa/uyV2rpjq/JNFEBR71z/cWq/ABG5K+mf6U6TH7Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419031;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=;
	b=0f75nnupwhhf5RNV55CbKukil250Dkd+QnviJFB14OtJ6bnt7ECHV4ld+jqfupRWlrCw
	 CMRcO+487ugAzczB/54Q9awX846zBridqk8y/jv+0+PezPtWj256ec2QkmDq4k9So329W
	 8kJTQp4sgpisNo4duVhVXV+am3JKvMxbepiuIopmq4KUEi3AjoXMWSSTh+DZ4epdxSekw
	 pSw5Nsqx2UmqFe3orcovHgneheUw2zELIPP63Govg+/bmotcX/+fK1pVhOPtXpSPMZ5eS
	 8enDyFc0jWzxhFxPg6KAt2DVtTRKh1ggM6Z++3KADME2YFZcV76gj7i7p9i2oirT1qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ChINpBnc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518E2606A337
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 21:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 518E2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ChINpBnc
ARC-Seal: i=1; a=rsa-sha256; t=1796419003; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=O+cE5goUpKDmdLKyltxwDmvkz1FawPpIlm280KXoN8d1iutVjoykq1vk2/3Z32NnozIEYXCN/WwWLa0mbrMzcYzHZJkEB73pfufQXpT+GA/VSxeNdKRhSCMe5NpM7P5kqLiSp4PEuC6dBMp85dvp9TTTl+tSuy9y8++Y2Q2yh0k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796419003; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=; 
	b=kukq57rBfIbA5XiM6jINnxcUPcmPD6q7zQk8vnKk9ebP6vx+BVgnXpuIYHAjVsdPft7F9TwNuKzrFcirh0lFYUuq+t9A20Ltzo1zsEGySIoIT9wJ2L1EeXflZ1k54+cuOU/3cWshOUd/Yjq8PNKDdkYRu35Q+tKhhXInpk5kC6Y=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=ChINpBnc8xEj+G+4hvZxU6hV5irprtVnTzJYLEl84/uNTld9COuIoNaC3Ed3r3Pi2pm79vJL0AvsRyeeJNAg85Iz1KDndwcVNX6QX4x5s2bHaEfnRGDFGa/w5zs7S3Y/xMNVxpXD190wcnAQ1rmYNvdM7hNvXsSWc9kDeQDtORo=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796419002145591.1749329639641;
	Fri, 4 Dec 2026 13:16:42 -0800 (PST)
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
Subject: Re: [PATCH v3 4/5] rust: drm: gem: add an is_imported() accessor
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-4-8ca393e83e20@jannau.net>
Date: Fri, 4 Dec 2026 18:16:25 -0300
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
 Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Transfer-Encoding: 7bit
Message-Id: <45C70626-8372-447F-BE0C-57A57EBA1518@collabora.com>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-4-8ca393e83e20@jannau.net>
To: Janne Grunau <j@jannau.net>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
