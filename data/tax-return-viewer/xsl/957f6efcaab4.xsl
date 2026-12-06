<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01TTSTT40">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				 <tr>
					<td class="align-c">
Cá nhân cho thuê tài sản trực tiếp khai thuế/ Tổ chức, cá nhân khai thuế thay, nộp thuế thay cho cá nhân ủy quyền theo quy định của pháp luật dân sự<xsl:if test="$tkchinh/Header/khaiTheoPLuatDanSu= 'true' ">[x]</xsl:if> 
                        </td>
                </tr>
                
                 <tr>
					<td class="align-c">
Doanh nghiệp, tổ chức kinh tế khai thuế thay, nộp thuế thay theo pháp luật thuế<xsl:if test="$tkchinh/Header/khaiTheoPLuatThue= 'true' ">[x]</xsl:if> 
                        </td>
                </tr>

				<tr>
				   <td class="align-c">
					<b>[01]</b> Kỳ tính thuế:
				  	<xsl:if test="$kieuKy='Y'">  <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						
					</xsl:if>
				
					
					<xsl:if test="$kieuKy='Q'">  <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>  <br/>
					
					</xsl:if>
					
					
						<xsl:if test="$kieuKy='M'">  <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>  <br/>
						</xsl:if>
						<xsl:if test="$kieuKy='D'">  
					
					 Kỳ thanh toán: Từ ngày: <xsl:value-of select="$tuNgay"/> 	
               	
               	
               	
               Đến ngày: <xsl:value-of select="$denNgay"/>

					
					</xsl:if>
						
				</td>	
				</tr>		
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			
			<br/>
			<table width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>[06] </b> Địa chỉ liên hệ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[07] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>  
					
						<b>[08] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>  
					
						<b>[09]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
					<b>[10]</b>Số CMND (trường hợp cá nhân quốc tịch Việt Nam): <xsl:value-of select="$tkchinh/Header/ct10"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
					<b>[11]</b> Hộ chiếu (trường hợp cá nhân không có quốc tịch Việt nam): <xsl:value-of select="$tkchinh/Header/ct11"/>
					</td>
				</tr>
				
				<tr>
						<td>
						<b>[12]</b>Trường hợp cá nhân kinh doanh chưa đăng ký thuế thì khai thêm các thông tin sau: <xsl:value-of select="$tkchinh/Header/TruongHopCNKDChuaDKT"/>
						</td>
					</tr>
					<tr>
					
						<td colspan="3">
						<b>[12a]</b>Ngày sinh: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct12a_ngaySinh"/><xsl:value-of select="ihtkk:stringDatetime(ct12a_ngaySinh,'dd/mm/yyyy')"/>  
						
						<b>[12b]</b> Quốc tịch: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct12b_tenQuocTich"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
						<b>[12c]</b> Số CMND/CCCD: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct12c_soCMND_CCCD"/>  
					
						<b>[12c.1]</b> Ngày cấp: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct12c_1_ngayCap"/><xsl:value-of select="ihtkk:stringDatetime(ct12c_1_ngayCap,'dd/mm/yyyy')"/>  
						
						<b>[12c.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct12c_2_noiCap_ten"/>
						</td>
					</tr>
					<tr>
						<td>
						<b/>Trường hợp cá nhân kinh doanh thuộc đối tượng không có CMND/CCCD tại Việt Nam thì kê khai thông tin tại một trong các thông tin sau:
						</td>
					</tr>
					<tr>
						<td colspan="3">
						<b>[12d]</b> Số hộ chiếu: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12d_soHoChieu"/>  
						
						<b>[12d.1]</b> Ngày cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12d_1_ngayCap"/><xsl:value-of select="ihtkk:stringDatetime(ct12d_1_ngayCap,'dd/mm/yyyy')"/>    
						
						<b>[12d.2]</b> Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12d_2_noiCap_ten"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12đ]</b> Số giấy thông hành (đối với thương nhân nước ngoài):  <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12dd_soGiayThongHanh"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
						<b>[12đ.1]</b>Ngày cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12dd_1_ngayCap"/><xsl:value-of select="ihtkk:stringDatetime(ct12dd_1_ngayCap,'dd/mm/yyyy')"/>  
						
						<b>[12đ.2]</b>Nơicấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12dd_2_noiCap_ten"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12e]</b>Số CMND biên giới (đối với thương nhân nước ngoài): <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12e_soCMNDBienGioi"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
						<b>[12e.1]</b>Ngày cấp:<xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12e_1_ngayCap"/><xsl:value-of select="ihtkk:stringDatetime(ct12e_1_ngayCap,'dd/mm/yyyy')"/>  
						
						<b>[12e.2]</b>Nơi cấp:<xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12e_2_noiCap_ten"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12f]</b>Số Giấy tờ chứng thực cá nhân khác:<xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12f_soGiayToKhac"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
						<b>[12f.1]</b>Ngày cấp:<xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12f_1_ngayCap"/><xsl:value-of select="ihtkk:stringDatetime(ct12f_1_ngayCap,'dd/mm/yyyy')"/>  
						
						<b>[12f.2]</b>Nơi cấp:<xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct12f_2_noiCap_ten"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12g]</b>Nơi đăng ký thường trú:
						</td>
					</tr>
					<tr>
						<td>
						<b>[12g.1]</b>Số nhà, đường phố/xóm/ấp/thôn: <xsl:value-of select="$tkchinh/Header/CT12g/ct12g_soNha"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12g.2]</b>Phường/xã/Thị trấn: <xsl:value-of select="$tkchinh/Header/CT12g/ct12g_tenPhuong"/>
						</td>
					</tr>
						<tr>
						<td>
						<b>[12g.3]</b>Quận/Huyện/Thị xã/Thành phố thuộc tỉnh: <xsl:value-of select="$tkchinh/Header/CT12g/ct12g_tenQuan"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12g.4]</b>Tỉnh/ Thành phố: <xsl:value-of select="$tkchinh/Header/CT12g/ct12g_tenTinh"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12h]</b>Chỗ ở hiện tại:
						</td>
					</tr>
					<tr>
						<td>
						<b>[12h.1]</b>Số nhà, đường phố/xóm/ấp/thôn: <xsl:value-of select="$tkchinh/Header/CT12h/ct12h_soNha"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12h.2]</b>Phường/xã/Thị trấn: <xsl:value-of select="$tkchinh/Header/CT12h/ct12h_tenPhuong"/>
						</td>
					</tr>
						<tr>
						<td>
						<b>[12h.3]</b>Quận/Huyện/Thị xã/Thành phố thuộc tỉnh: <xsl:value-of select="$tkchinh/Header/CT12h/ct12h_tenQuan"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12h.4]</b>Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/Header/CT12h/ct12h_tenTinh"/>
						</td>
					</tr>
					<tr>
						<td>
						<b>[12i]</b>Giấy chứng nhận đăng ký hộ kinh doanh (nếu có): Số<xsl:value-of select="$tkchinh/Header/CT12i/ct12i_soGiayTo"/>
						</td>
					</tr>
					<tr>
					<td colspan="3">
						<b>[12i.1]</b>Ngày cấp: <xsl:value-of select="$tkchinh/Header/CT12i/ct12i_ngayCap"/><xsl:value-of select="ihtkk:stringDatetime(ct12i_ngayCap,'dd/mm/yyyy')"/>  
						
						<b>[12i.2]</b>Cơ quan cấp: <xsl:value-of select="$tkchinh/Header/CT12i/ct12i_coQuanCap"/>
						</td>
					</tr>
					<tr>
					<td>
						<b>[12k]</b>Vốn kinh doanh (đồng) <xsl:value-of select="$tkchinh/Header/ct12k"/>
						</td>
					</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[13] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[14] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					
					<tr>
						<td>
							<b>[15] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
					
					<tr>
						<td>
						<b>[16]</b>Tổ chức nộp thuế thay (nếu có): <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct16"/>
						</td>
					</tr>
				    <tr>
						<td>
						<b>[17]</b> Mã số thuế: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct17"/>
						</td>
					</tr>
				    <tr>
						<td>
						<b>[18]</b> Địa chỉ: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct18"/>
						</td>
					</tr>
				    <tr>
						<td colspan="3">
						<b>[19]</b> Điện thoại: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct19"/>  
						
						<b>[20]</b>] Fax: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct20"/>  
						
						<b>[21]</b> Email: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct21"/>
						</td>
					</tr>
			<tr>
					<td>
					<b>[22]</b> Văn bản uỷ quyền (nếu có): Số: <xsl:value-of select="$tkchinh/Header/CT22/so"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay,'yyyy')"/>
					</td> 
					</tr>
				
		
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 40/2021/TT-BTC ngày 01/6/2021  của Bộ trưởng Bộ Tài Chính'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01TTSTT40">
		<xsl:with-param name="mauTKhai" select="'01/TTS'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân có hoạt động cho thuê tài sản trực tiếp khai thuế với cơ quan thuế và tổ chức khai thay cho cá nhân)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            
                      		<div> <b>A. PHẦN CÁ NHÂN KÊ KHAI NGHĨA VỤ THUẾ</b> </div>	
							<br/>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						        <table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>
										<td class="align-c"><b>Chỉ tiêu</b></td>
										<td class="align-c"><b>Mã chỉ tiêu</b></td>
										<td class="align-c"><b>Số tiền</b></td>
									</tr>
									<tr>
										<td class="align-c">1</td>
										<td>Tổng doanh thu phát sinh trong kỳ</td>
										<td class="align-c"><b>[23]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct23)"/></td>
									</tr>
									<tr>
										<td class="align-c">2</td>
										<td>Tổng doanh thu tính thuế </td>
										<td class="align-c"><b>[24]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct24)"/></td>
									</tr>

									<tr>
										<td class="align-c">3</td>
										<td>Tổng số thuế GTGT phải nộp</td>
										<td class="align-c"><b>[25]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct25)"/></td>
									</tr>
									<tr>
										<td class="align-c">4</td>
										<td>Tổng số thuế TNCN phát sinh trong kỳ</td>
										<td class="align-c"><b>[26]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct26)"/></td>
									</tr>
									<tr>
										<td class="align-c">5</td>
										<td>Tiền phạt, bồi thường mà bên cho thuê nhận được theo thoả thuận tại hợp đồng (nếu có)</td>
										<td class="align-c"><b>[27]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct27)"/></td>
									</tr>
									<tr>
										<td class="align-c">6</td>
										<td>Tổng số thuế TNCN phải nộp từ tiền nhận bồi thường, phạt vi phạm hợp đồng (nếu có)</td>
										<td class="align-c"><b>[28]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct28)"/></td>
									</tr>
									<tr>
										<td class="align-c">7</td>
										<td>Tổng số thuế TNCN phải nộp [29]=[26]+[28]</td>
										<td class="align-c"><b>[29]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct29)"/></td>
									</tr>
								</table>
								<div><i>(TNCN: Thu nhập cá nhân; GTGT: Giá trị gia tăng)</i></div>
                      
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