<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_02_10">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<b><xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></b>
					
					<br/>-------------------
					 <br/>Số: <xsl:value-of select="$tkchinh/Header/tenNNT_so"/>
					</td>
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
														
					</td>
					
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					<xsl:value-of select="$tkchinh/Header/diaDanh"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
					</td>
				</tr>
				<tr>
				<td class="align-c" colspan="2">
					<br/>		
		<b>
						THÔNG BÁO
						<br/> VỀ VIỆC THỰC HIỆN HỢP ÐỒNG DỊCH VỤ VỚI ÐẠI LÝ THUẾ </b>
						<br/>-------------------------
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					Kính gửi: <xsl:value-of select="$tkchinh/Header/kinhGui"/>
					</td>
				</tr>
				<tr>
				<td colspan="2">
				         Căn cứ Thông tư số 10/2021/TT-BTC ngày 26/01/2021 của Bộ Tài chính hướng dẫn quản lý hành nghề dịch vụ làm thủ tục về thuế; 
				</td>
				</tr>
				
				<tr>
				<td colspan="2">
				         Căn cứ hợp đồng số  <xsl:value-of select="$tkchinh/Header/so"/> ngày  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'yyyy')"/> ký với <xsl:value-of select="$tkchinh/Header/ten_DaiLyThue"/>, mã số thuế <xsl:value-of select="$tkchinh/Header/mst_DaiLyThue"/>
				</td>
				</tr>
				<tr>
				<td colspan="2">
				         <xsl:value-of select="$ttkthue/NNT/tenNNT"/>, mã số thuế <xsl:value-of select="$ttkthue/NNT/mst"/>, số điện thoại:<xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/> thông báo cơ quan thuế về việc thực hiện/tạm dừng/chấm dứt hợp đồng/dịch vụ làm thủ tục về thuế như sau:
				</td>
				</tr>
				
				
			</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="''"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_02_10">
		<xsl:with-param name="mauTKhai" select="'Mẫu 2.10'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'THÔNG BÁO  Về việc thực hiện hợp đồng dịch vụ với đại lý thuế'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            
						       <table class="tkhai_table">
									<tr>
										<td class="align-c" rowspan="2"><b>STT</b></td>
										<td class="align-c" rowspan="2"><b>Nội dung</b></td>
																			
										<td class="align-c" colspan="2"><b>Thời gian thực hiện</b></td>
										<td class="align-c" colspan="2"><b>Thời gian tạm dừng</b></td>
										<td class="align-c" colspan="1"><b>Thời gian chấm dứt</b></td>
										<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
									</tr>
			                        <tr>
				                        <td class="align-c"><b>Từ ngày (Từ kỳ)</b></td>
				                        <td class="align-c"><b>Đến ngày (Đến kỳ)</b></td>
										<td class="align-c"><b>Từ ngày (Từ kỳ)</b></td>
				                        <td class="align-c"><b>Đến ngày (Đến kỳ)</b></td>
										<td class="align-c"><b>Từ ngày (Từ kỳ)</b></td>				                      
			                        </tr>
				        <tr>
						    <td class="align-c"><b>I</b></td>
						    <td class="align-l"><b>Dịch vụ thực hiện thủ tục về thuế </b></td>
  						    
						    <td/>
						    <td/>
							<td/>
							<td/>
							<td/>
							<td/>
          				</tr>
						 <tr>
						    <td class="align-c"><b>1</b></td>
						    <td class="align-l"><b>Đăng ký thuế</b></td>
  						   
						    <td/>
						    <td/>
							 <td/>
							  <td/>
							   <td/>
							    <td/>
          				</tr>
						<xsl:for-each select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/DangKyThue/ChiTietDangKyThue">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c">1.<xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ten_NoiDung"/></td>
								
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(chamDutTuNgay,'dd/mm/yyyy')"/></td>
								 <td class="align-l"><xsl:value-of select="ghiChu"/></td>
								</tr>
	         		</xsl:for-each>	
						 <tr>
						    <td class="align-c"><b>2</b></td>
						    <td class="align-l"><b>Dịch vụ khai thuế</b></td>
  						
						    <td/>
						    <td/>
							<td/>
							<td/>
							<td/>
							<td/>
          				</tr>
						 
					
					<xsl:for-each select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/KhaiThue/ChiTietKhaiThue">
							<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c">2.<xsl:value-of select="$currentRows"/></td>
									<td class="align-l"><b><xsl:value-of select="ten_SacThue"/></b></td>
									<td/>
									<td/>
									
									<td/>
									<td/>
									<td/>
									<td/>
									
								</tr>
	          				<xsl:for-each select="ChiTietToKhai">
								<xsl:variable name="currentRows1" select="position()"/>
								<tr>
									<td class="align-c">2.<xsl:value-of select="$currentRows"/>.<xsl:value-of select="$currentRows1"/></td>
									<td class="align-l"><xsl:value-of select="ten_NoiDung"/></td>
								
								<td class="align-c"><xsl:value-of select="thucHienTuNgay"/></td>
								<td class="align-c"><xsl:value-of select="thucHienDenNgay"/></td>
								<td class="align-c"><xsl:value-of select="tamDungTuNgay"/></td>
								<td class="align-c"><xsl:value-of select="tamDungDenNgay"/></td>
								<td class="align-c"><xsl:value-of select="chamDutTuNgay"/></td>
								
								 <td class="align-l"><xsl:value-of select="ghiChu"/></td>
													
								</tr>
							</xsl:for-each>	       				 
						</xsl:for-each>		
						<tr>
						    <td class="align-c"><b>3</b></td>
							<td class="align-l"><b>Nộp thuế       <xsl:if test="$tkchinh/BangThongTinChiTiet/DVThuTucThue/NopThue/dichVuNopThue= 'true' ">[x]</xsl:if> 
                        </b></td>
						        
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/NopThue/thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/NopThue/thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/NopThue/tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/NopThue/tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/NopThue/chamDutTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/NopThue/ghiChu"/></td>
								</tr>
						<tr>
						    <td class="align-c"><b>4</b></td>
							<td class="align-l"><b>Văn bản đề nghị tra soát       <xsl:if test="$tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNTraSoat/dichVuTraSoat= 'true' ">[x]</xsl:if> 
                        </b></td>
						        
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNTraSoat/thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNTraSoat/thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNTraSoat/tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNTraSoat/tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNTraSoat/chamDutTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNTraSoat/ghiChu"/></td>
								</tr>
								<tr>
						    <td class="align-c"><b>5</b></td>
							<td class="align-l"><b>Văn bản đề nghị xác nhận việc thực hiện nghĩa vụ thuế với ngân sách nhà nước       <xsl:if test="$tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXNNghiaVuThue/dichVuDNXN= 'true' ">[x]</xsl:if> 
                        </b></td>
						        
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXNNghiaVuThue/thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXNNghiaVuThue/thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXNNghiaVuThue/tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXNNghiaVuThue/tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXNNghiaVuThue/chamDutTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXNNghiaVuThue/ghiChu"/></td>
								</tr>
									<tr>
						    <td class="align-c"><b>6</b></td>
							<td class="align-l"><b>Văn bản đề nghị xử lý số tiền thuế, tiền chậm nộp, tiền phạt nộp thừa       <xsl:if test="$tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXLNopThua/dichVuDNXLNopThua= 'true' ">[x]</xsl:if> 
                        </b></td>
						        
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXLNopThua/thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXLNopThua/thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXLNopThua/tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXLNopThua/tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXLNopThua/chamDutTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/VanBanDNXLNopThua/ghiChu"/></td>
								</tr>
								<tr>
						    <td class="align-c"><b>7</b></td>
						    <td class="align-l"><b>Hoàn thuế</b></td>
  						    <td/>
						    <td/>
						    
							 <td/>
							  <td/>
							   <td/>
							    <td/>
          				</tr>
						<xsl:for-each select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/HoanThue/ChiTietHoanThue">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c">7.<xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ten_NoiDung"/></td>
								
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(chamDutTuNgay,'dd/mm/yyyy')"/></td>
								 <td class="align-l"><xsl:value-of select="ghiChu"/></td>
								</tr>
	         		</xsl:for-each>	
                          <tr>
						    <td class="align-c"><b>8</b></td>
						    <td class="align-l"><b>Miễn, giảm thuế</b></td>
  						    <td/>
						    <td/>
						   
							 <td/>
							  <td/>
							   <td/>
							    <td/>
          				</tr>
						<tr>
						    <td class="align-c"><b>8.1</b></td>
							<td class="align-l"><b>Miễn thuế       <xsl:if test="$tkchinh/BangThongTinChiTiet/DVThuTucThue/MienThue/dichVuMienGiamThue= 'true' ">[x]</xsl:if> 
                        </b></td>
						        
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/MienThue/thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/MienThue/thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/MienThue/tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/MienThue/tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/MienThue/chamDutTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/MienThue/ghiChu"/></td>
								</tr>
						
						<tr>
						    <td class="align-c"><b>8.2</b></td>
							<td class="align-l"><b>Giảm thuế       <xsl:if test="$tkchinh/BangThongTinChiTiet/DVThuTucThue/GiamThue/dichVuMienGiamThue= 'true' ">[x]</xsl:if> 
                        </b></td>
						        
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/GiamThue/thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/GiamThue/thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/GiamThue/tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/GiamThue/tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/BangThongTinChiTiet/DVThuTucThue/GiamThue/chamDutTuNgay,'dd/mm/yyyy')"/></td>
								 <td class="align-l"><xsl:value-of select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/GiamThue/ghiChu"/></td>
								</tr>
	         		
						<tr>
						    <td class="align-c"><b>9</b></td>
						    <td class="align-l"><b>Dịch vụ thủ tục khác</b></td>
  						   
						    <td/>
						    <td/>
							 <td/>
							  <td/>
							   <td/>
							    <td/>
          				</tr>
						<xsl:for-each select="$tkchinh/BangThongTinChiTiet/DVThuTucThue/ThuTucKhac/ChiTietThuTucKhac">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c">9.<xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="noiDung"/></td>
								
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(chamDutTuNgay,'dd/mm/yyyy')"/></td>
								 <td class="align-l"><xsl:value-of select="ghiChu"/></td>
								</tr>
	         		</xsl:for-each>	
						
						<tr>
						    <td class="align-c"><b>II</b></td>
						    <td class="align-l"><b>Dịch vụ tư vấn thuế</b></td>
  						    <td/>
						    
						    <td/>
							 <td/>
							  <td/>
							   <td/>
							    <td/>
          				</tr>
						<xsl:for-each select="$tkchinh/BangThongTinChiTiet/DVTuVanThue/ChiTietDVTuVanThue">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="noiDung"/></td>
								
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(chamDutTuNgay,'dd/mm/yyyy')"/></td>
								 <td class="align-l"><xsl:value-of select="ghiChu"/></td>
								</tr>
	         		</xsl:for-each>	
						<tr>
						    <td class="align-c"><b>III</b></td>
						    <td class="align-l"><b>Dịch vụ kế toán cho doanh nghiệp siêu nhỏ</b></td>
  						    <td/>
						    <td/>
						   
							 <td/>
							  <td/>
							   <td/>
							    <td/>
          				</tr>
						<xsl:for-each select="$tkchinh/BangThongTinChiTiet/DVKT_DNSieuNho/ChiTietDVKT_DNSieuNho">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="noiDung"/></td>
								
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thucHienDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungTuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tamDungDenNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(chamDutTuNgay,'dd/mm/yyyy')"/></td>
								 <td class="align-l"><xsl:value-of select="ghiChu"/></td>
								</tr>
	         		</xsl:for-each>	
                      </table>
								
                      
		</div>	
		</div>
		<xsl:call-template name="tkhaiFooter">
	</xsl:call-template>
	<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>