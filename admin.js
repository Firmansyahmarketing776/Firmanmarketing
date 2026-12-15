const c=window.FIRMAN_CONFIG||{};
const login=document.getElementById('loginForm');
const panel=document.getElementById('panel');
const notice=document.getElementById('setupNotice');
let client=null;
if(c.SUPABASE_URL&&c.SUPABASE_ANON_KEY&&window.supabase){
  client=window.supabase.createClient(c.SUPABASE_URL,c.SUPABASE_ANON_KEY);
  notice.style.display='none';
}
const msg=(id,value)=>{document.getElementById(id).textContent=value;};
async function verifyAdmin(){
  const {data:{user},error:sessionError}=await client.auth.getUser();
  if(sessionError||!user)return false;
  const {data,error}=await client.from('admin_users').select('user_id').eq('user_id',user.id).maybeSingle();
  if(error||!data){await client.auth.signOut();return false;}
  return true;
}
login.addEventListener('submit',async e=>{
  e.preventDefault();
  if(!client){msg('loginMsg','Backend belum dikonfigurasi. Ikuti README terlebih dahulu.');return;}
  const {error}=await client.auth.signInWithPassword({email:document.getElementById('email').value,password:document.getElementById('password').value});
  if(error){msg('loginMsg','Login gagal. Periksa email dan kata sandi.');return;}
  if(!(await verifyAdmin())){msg('loginMsg','Akun berhasil login, tetapi belum terdaftar sebagai admin website. Minta pemilik project menambahkan User ID ke tabel admin_users.');return;}
  login.style.display='none';panel.style.display='block';
});
document.getElementById('propertyForm').addEventListener('submit',async e=>{
  e.preventDefault();if(!client)return;
  if(!(await verifyAdmin())){msg('adminMsg','Sesi admin tidak valid. Silakan login kembali.');return;}
  const form=e.currentTarget;const values=Object.fromEntries(new FormData(form));
  values.published=form.elements.published.checked;
  const {error}=await client.from('properties').insert(values);
  msg('adminMsg',error?'Gagal menyimpan properti. Periksa konfigurasi database dan kolom wajib.':'Properti berhasil disimpan. Muat ulang website publik untuk melihatnya.');
  if(!error)form.reset();
});
document.getElementById('logout').addEventListener('click',async()=>{if(client)await client.auth.signOut();location.reload();});
