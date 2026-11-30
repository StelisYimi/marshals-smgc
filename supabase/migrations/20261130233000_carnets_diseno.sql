-- Diseño del carnet: 'clasico' (QR de verificación, el de todo el equipo) o 'gva' (logo GVA abajo a la izquierda y QR de beneficios de RH).
alter table public.carnets add column if not exists diseno text not null default 'clasico' check (diseno in ('clasico','gva'));
update public.carnets set diseno = 'gva' where codigo = '00249';   -- carnet del Gerente de Operaciones
