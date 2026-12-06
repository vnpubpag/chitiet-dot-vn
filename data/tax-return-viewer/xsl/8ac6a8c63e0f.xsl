<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếễọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_02_TEM_TT31">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
					</td>
					<td style="width:15% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
				<td class="align-c">
				<i><xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				</tr>
				
				<tr>
					<td class="align-c">
					<br/>		
				
						<b>KẾ HOẠCH MUA/MUA BỔ SUNG/ĐƠN ĐỀ NGHỊ MUA TEM ĐIỆN TỬ THUỐC LÁ HOẶC TEM ĐIỆN TỬ RƯỢU SẢN XUẤT ĐỂ TIÊU THỤ TRONG NƯỚC </b>
					</td>
				</tr>
				<tr>
				
					<td class="align-c">
						<b>NĂM: <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/></b>
					</td>
				</tr>
				<tr>
					<td class="align-c">
					<br/>
					<b> Kính gửi:  </b> <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/> (1)
					<br/>
					<br/>
					</td>
					</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/dangKyKHLanDau='true' or $tkchinh/Header/dangKyKHLanDau='1' ">							                             
						             <input type="checkbox" checked="true" disabled="disabled"/>    Đăng ký kế hoạch lần đầu  
						</xsl:if>
						<xsl:if test="$tkchinh/Header/dangKyKHLanDau='false' or $tkchinh/Header/dangKyKHLanDau='0' ">							                             
						             <input type="checkbox" disabled="disabled"/>    Đăng ký kế hoạch lần đầu  
						</xsl:if>
										
					</td>
					
				</tr>
				<tr>
					<td class="align-l">
						
						<xsl:if test="$tkchinh/Header/dangKyKHBoSung='true' or $tkchinh/Header/dangKyKHBoSung='1'">							                             
						             <input type="checkbox" checked="true" disabled="disabled"/>    Đăng ký kế hoạch bổ sung lần thứ: <xsl:value-of select="$tkchinh/Header/lanThu"/><br/>  
						</xsl:if>
						<xsl:if test="$tkchinh/Header/dangKyKHBoSung='false' or $tkchinh/Header/dangKyKHBoSung='0' ">							                             
						             <input type="checkbox" disabled="disabled"/>    Đăng ký kế hoạch bổ sung lần thứ: <xsl:value-of select="$tkchinh/Header/lanThu"/><br/>   
						</xsl:if>					
					</td>
					
				</tr>
					<tr>
					<td class="align-l">
						
						<xsl:if test="$tkchinh/Header/donDeNghiMua='true' or $tkchinh/Header/donDeNghiMua='1'">							                             
						             <input type="checkbox" checked="true" disabled="disabled"/>    Đơn đề nghị mua  
						</xsl:if>
						<xsl:if test="$tkchinh/Header/donDeNghiMua='false' or $tkchinh/Header/donDeNghiMua='0' ">							                             
						             <input type="checkbox" disabled="disabled"/>    Đơn đề nghị mua   
						</xsl:if>					
					</td>
					
				</tr>
			</table>
			
						<br/>
			
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_02_TEM_TT31">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>            Tôi xin cam kết hoàn toàn chịu trách nhiệm trước pháp luật về việc quản lý, sử dụng tem điện tử thuốc lá hoặc tem điện tử rượu theo đúng quy định./.</span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					

				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				
				</td>
				
		</tr>
		
			<tr>
				
				<td width="35%"/>
				<td width="25%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="40%" class="align-c">
					<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b>
					<br/>
					<i> (Chữ ký số, chữ ký điện tử của người nộp thuế)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="40%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
     
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		 <xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 93/2026/TT-BTC ngày 01/07/2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_02_TEM_TT31">
		<xsl:with-param name="mauTKhai" select="'02/TEM'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<xsl:if test="$tkchinh/BangKHMuaTem/ChiTietKH/kyHieuMauTem='TTL' and ($tkchinh/Header/dangKyKHLanDau='true' or $tkchinh/Header/dangKyKHLanDau='1' or $tkchinh/Header/dangKyKHBoSung='true' or $tkchinh/Header/dangKyKHBoSung='1') ">
		
		<table class="ttinnnt_table">
				
					<tr>
					<td>
					      Tên doanh nghiệp, tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					</tr>
					<tr>
					<td>
					     Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
					</tr>
					<tr>
					<td>
					      Địa chỉ:  <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, 
							<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, 
							<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
							
					</td>
					</tr>
					
					<tr>
					<td>
					
					     
					Căn cứ Giấy phép sản xuất sản phẩm thuốc lá số <xsl:value-of select="$tkchinh/soGiayPhepSX"/> do <xsl:value-of select="$tkchinh/noiCapGiayPhep"/> cấp ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayGiayPhepSX,'dd/mm/yyyy')"/>,
					trong đó có quy định:
					</td>
					</tr>
					<tr>
					<td>
					     - Sản lượng thuốc lá được phép sản xuất để tiêu thụ trong nước: <xsl:value-of select="ihtkk:formatNumber($tkchinh/sanLuong)"/>
					</td>
					</tr>
					
					<tr>
					<td>
					     - Thời hạn được phép sản xuất là: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/thoiHan,'dd/mm/yyyy')"/>
					</td>
					</tr>
					
					<tr>
					<td>
					     <xsl:value-of select="$ttkthue/NNT/tenNNT"/> lập kế hoạch mua/mua bổ sung như sau:
					</td>
					</tr>
					
				
			</table>
			
		<table width="100%">
			<tr>
				<td class="align-r">
					<i>Đơn vị tính: Tem</i>
				</td>
			</tr>
		</table>
			<table class="tkhai_table">		
			
				
					<tr>
						   <td class="align-c"><b>STT</b></td>
						   
						   <td class="align-c"><b>Ký hiệu mẫu tem</b></td>
						   <td class="align-c"><b>Kế hoạch mua</b></td>
						   <td class="align-c"><b>Kế hoạch mua bổ sung</b></td>	
							
							<td class="align-c"><b>Lý do</b></td>
					</tr>
					<tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
						   <td class="align-c"><b>(5)</b></td>
							
													
					</tr>
					<xsl:for-each select="$tkchinh/BangKHMuaTem/ChiTietKH">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									
									
									<td class="align-c"><xsl:value-of select="kyHieuMauTem"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(kHMuaNam)"/></td>									
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(kHMuaBS)"/></td>
									
									<td class="align-l"><xsl:value-of select="lyDo"/></td>	
								 	
								</tr>
					</xsl:for-each>
													 
			</table>
			</xsl:if>
			<xsl:if test="$tkchinh/BangKHMuaTem/ChiTietKH/kyHieuMauTem !='TTL' and ($tkchinh/Header/dangKyKHLanDau='true' or $tkchinh/Header/dangKyKHLanDau='1' or $tkchinh/Header/dangKyKHBoSung='true' or $tkchinh/Header/dangKyKHBoSung='1') ">
		
		<table class="ttinnnt_table">
				
					<tr>
					<td>
					      Tên doanh nghiệp, tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					</tr>
					<tr>
					<td>
					     Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
					</tr>
					<tr>
					<td>
					      Địa chỉ:  <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, 
							<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, 
							<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
					</tr>						
					
					
					<tr>
					<td>
					     <xsl:value-of select="$ttkthue/NNT/tenNNT"/> lập kế hoạch mua/mua bổ sung tem như sau:
					</td>
					</tr>
					
				
			</table>
			
		<table width="100%">
			<tr>
				<td class="align-r">
					<i>Đơn vị tính: Tem</i>
				</td>
			</tr>
		</table>
			<table class="tkhai_table">		
			
				
					<tr>
						   <td class="align-c"><b>STT</b></td>
						   
						   <td class="align-c"><b>Ký hiệu mẫu tem</b></td>
						   <td class="align-c"><b>Kế hoạch mua</b></td>
						   <td class="align-c"><b>Kế hoạch mua bổ sung</b></td>	
							
							<td class="align-c"><b>Lý do</b></td>
					</tr>
					<tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
						   <td class="align-c"><b>(5)</b></td>
							
													
					</tr>
					<xsl:for-each select="$tkchinh/BangKHMuaTem/ChiTietKH">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									
									
									<td class="align-c"><xsl:value-of select="kyHieuMauTem"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(kHMuaNam)"/></td>									
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(kHMuaBS)"/></td>
									
									<td class="align-l"><xsl:value-of select="lyDo"/></td>	
								 	
								</tr>
					</xsl:for-each>
													 
			</table>
			</xsl:if>
			<xsl:if test="$tkchinh/Header/donDeNghiMua='true' or $tkchinh/Header/donDeNghiMua='1'">
		
		<table class="ttinnnt_table">
				
					<tr>
					<td>
					      Tên doanh nghiệp, tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					</tr>
					<tr>
					<td>
					     Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
					</tr>
					<tr>
					<td>
					      Địa chỉ:  <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, 
							<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, 
							<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
					</tr>						
					<tr>
					<td>
					     Thông tin người được giới thiệu đến mua tem:
					</td>
					</tr>
					<tr>
					<td>
					     Số CCCD/Hộ chiếu: <xsl:value-of select="$tkchinh/soGiayTo"/>
					     Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayCap,'dd/mm/yyyy')"/>
					     Nơi cấp: <xsl:value-of select="$tkchinh/tenNoiCap"/>
					</td>
					</tr>
					<tr>
					<td>
					     Họ tên: <xsl:value-of select="$tkchinh/hoTenNguoiMua"/>
					
					</td>
					</tr>
					
					<tr>
					<td>
					     <xsl:value-of select="$ttkthue/NNT/tenNNT"/> lập đơn đề nghị mua tem như sau:
					</td>
					</tr>
					
				
			</table>
			
		<table width="100%">
			<tr>
				<td class="align-r">
					<i>Đơn vị tính: Tem</i>
				</td>
			</tr>
		</table>
			<table class="tkhai_table">		
			
				
					<tr>
						   <td class="align-c"><b>STT</b></td>
						   
						   <td class="align-c"><b>Ký hiệu mẫu tem</b></td>
						   <td class="align-c"><b>Số lượng tem đề nghị mua kỳ này</b></td>	
							
							<td class="align-c"><b>Lý do</b></td>
					</tr>
					<tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
							
													
					</tr>
					<xsl:for-each select="$tkchinh/BangKHMuaTem/ChiTietKH">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									
									
									<td class="align-c"><xsl:value-of select="kyHieuMauTem"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(sLDeNghiMua)"/></td>
									
									<td class="align-l"><xsl:value-of select="lyDo"/></td>	
								 	
								</tr>
					</xsl:for-each>
													 
			</table>
			</xsl:if>
		</div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_02_TEM_TT31"/>
		
<div id="sigDiv"/>
</td>
</tr>
</table>		


	</xsl:template>		
</xsl:stylesheet>