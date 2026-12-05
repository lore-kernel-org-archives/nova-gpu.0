Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491000;
	b=I+GbeH59cs0ESRc5y7C5pD9g/p7jCsZzfP+H8uVBZ8tvq3YPyD72CwignI/ADxQUyVvF
	 liPhRJ0BIfOGweMNLrGY7Brn/cvGtHATRTuwqlDZJ4lbEX/Ua6Q6XhwNO5u5diMSo69oD
	 JMwwFC8vIRwc06Go8Z3Cv/X72jWlXgqr3iICNYeLW+7+XdBfxJf36MOfuHMZ0fxOD6jtA
	 +WYmyJ26T6e59Phvc0dnv9OBkwNIR+PjLR35/UsaaSjNaEuW1Tn7N+LxTVgvGmRy8ii4Z
	 bb5u96yanQsvdzyvRQ9Dc8IK8llE2TGWBDMKLho6RsubRXAdytn7vk+a6mL5DUiYaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=paEK3hxY1hEGH8Pks6fivqIgxE3ttPTi7QPkI0rg1WQ=;
	b=pMkm+JIuE+o2LFlXMyZHyrxBNDeiE2QmIXE/Bg6hOQMVGiicAYcjPAM1piXhz7kkYFm4
	 +eqZSxEsAJPUe6QgKVtaMSvpYkSKZxNFgcLK1Gvu/eSClSZNNRA64o5Yb4dlbqhdlZcZw
	 +ybuNMpywzgBl1AVcWQu4Jsyg/XaiCLQnEBS7xXzATjoZBnT00K5QON/qjN2TZQqzbQhd
	 sXX2cCiYZ01Q/ok+rHM9tblpbI99LpRwVZ//VzNqTSXF+7uOJz20uigJcGa/121KAXToN
	 6op7ocIavThxqplsriflSs684gqmC20fm5pQ1Iha+gB6akwLwPNrS/4pcJ/5Omgl/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz3a3JvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC63606A31F;
	Sat,  5 Dec 2026 17:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz3a3JvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E451F0092B;
	Sat,  5 Dec 2026 17:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490999;
	bh=paEK3hxY1hEGH8Pks6fivqIgxE3ttPTi7QPkI0rg1WQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hz3a3JvD6Fwt9bXwY5z6l8/Bmm5QVEYIj99N8zJID3BjGhE4hTLxdYLppYbSsH59A
	 CHH5vuNQrQ7qF4n5pQLFKlLN8q/ctF9ThS0xvCoOL8qpQab0qaB+cHXMQzWzE+TYkX
	 hW1SrlW8O3PK0D+oXjIlFlzHbY+1t08a0+yrjsRjFayi3nabextC9biNtPghGfXv64
	 AYci2SklXnDLifHBw/8PbEai1mXIM+MjsLcPsgDhzCv3lzFCZrTyTYU/kKIoiVjT2r
	 98rgHq/REAIWqEw+85XeDArz9a9ZB8vn+k4HDYZ8LC0rD2D68A0/mS306e9sFVEV3n
	 xKOG1GZsiNHcw==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: acourbot@nvidia.com,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] gpu: nova-core: mm: document fence signalling lock dependencies
Date: Sat,  5 Dec 2026 18:16:36 +0100
Message-ID: <20261205171636.4040557-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203215019.2870117-1-dakr@kernel.org>
References: <20261203215019.2870117-1-dakr@kernel.org>
X-Patch-Reply: applied
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu,  3 Dec 2026 22:50:02 +0100, Danilo Krummrich wrote:
> [PATCH 1/2] gpu: nova-core: mm: document fence signalling lock dependencies

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/2] gpu: nova-core: mm: document fence signalling lock dependencies
      commit: d3dfbaa8e747
[2/2] gpu: nova-core: mm: move TLB register access behind the mutex
      commit: 113a13cae8c3

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
