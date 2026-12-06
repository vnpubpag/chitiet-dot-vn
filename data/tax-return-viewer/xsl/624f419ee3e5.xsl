<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_01_CNKD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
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
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
			<table class="ttinnnt_table">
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
					<td><b>[5a]</b> Số CMND (trường hợp cá nhân quốc tịch Việt Nam):</td>
				</tr>
				<tr>
					<td>o	[5a.1] Số CMND: <xsl:value-of select="$tkchinh/Header/CT5a/ct5a1"/></td>
				</tr>
				<tr>
					<td>o	[5a.2] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT5a/ct5a2,'dd/mm/yyyy')"/></td>
				</tr>
				<tr>
					<td>o	[5a.3] Nơi cấp: <xsl:value-of select="$tkchinh/Header/CT5a/ct5a3"/> </td>
				</tr> 
				<tr>
					<td><b>[5b]</b> Hộ chiếu (trường hợp cá nhân không có quốc tịch Việt nam): </td>
				</tr>
				<tr>
					<td>o	[5b.1] Số hộ chiếu: <xsl:value-of select="$tkchinh/Header/CT5b/ct5b1"/> </td>
				</tr>   
				<tr>
					<td>o	[5b.2] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT5b/ct5b2,'dd/mm/yyyy')"/></td>
				</tr>   
				<tr>
					<td>o	[5b.3] Nơi cấp: <xsl:value-of select="$tkchinh/Header/CT5b/ct5b3"/></td>
				</tr>   
				<tr>
					<td><b>[06]</b> Ngành nghề kinh doanh: </td>
				</tr>
			
						<xsl:for-each select="$tkchinh/Header/CT06/NNgheKDoanh">
												<xsl:variable name="currentRows" select="position()"/>
										<tr>
										  <td><xsl:value-of select="$currentRows"/></td>
										  <td colspan="3"><xsl:value-of select="tenNNgheKDoanh"/></td>
										</tr>
						</xsl:for-each>	

				<tr>
					<td><b>[07]</b> Diện tích kinh doanh: <xsl:value-of select="$tkchinh/Header/ct07"/></td>
					<td><b>[07a]</b> Đi thuê: [<xsl:if test="$tkchinh/Header/ct07a='true'">x</xsl:if>]</td>
				</tr>
				<tr>
					<td><b>[08]</b> Số lượng lao động sử dụng thường xuyên: <xsl:value-of select="$tkchinh/Header/ct08"/></td>
				</tr>
				<tr>
					<td><b>[09]</b> Thời gian hoạt động trong ngày từ <xsl:value-of select="$tkchinh/Header/CT09/tuGio"/>: <xsl:value-of select="$tkchinh/Header/CT09/tuPhut"/> giờ đến <xsl:value-of select="$tkchinh/Header/CT09/denGio"/> <xsl:value-of select="$tkchinh/Header/CT09/denPhut"/></td>
				</tr>
				<tr>
					<td><b>[10] </b> Địa chỉ kinh doanh: </td>
				</tr>
				<tr>
					<td>o	Địa chỉ: <xsl:value-of select="$tkchinh/Header/CT10/diaChi"/></td>
				</tr>
				<tr>
					<td>o	[10.1] Phường/xã: <xsl:value-of select="$tkchinh/Header/CT10/ct10.1_ten"/></td>
				</tr>
				<tr>
					<td>o	[10.2] Quận/Huyện: <xsl:value-of select="$tkchinh/Header/CT10/ct10.2_ten"/></td>
				</tr>
				<tr>
					<td>o	[10.3] Tỉnh/TP: <xsl:value-of select="$tkchinh/Header/CT10/ct10.3_ten"/> </td>
				</tr>
				<tr>
					<td>
						<b>[11] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[12] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[13]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td>
					<b>[14]</b> Văn bản uỷ quyền (nếu có): Số: <xsl:value-of select="$tkchinh/Header/CT14/tenVanBanUQ"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT14/ngayVanBanUQ,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT14/ngayVanBanUQ,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT14/ngayVanBanUQ,'yyyy')"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[15] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[16] Mã số thuế: </b>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[17]</b> Địa chỉ: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[18]</b> Quận/Huyện: 
                        </td>
						<td colspan="2">
							<b>[19] </b>Tỉnh/Thành phố: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[20]</b> Điện thoại: 
                        </td>
						<td>
							<b>[21]</b> Fax: 
                        </td>
						<td>
							<b>[22]</b> E-mail: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[23] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td colspan="2"> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[15] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[16] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[17]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[18]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							<b>[19] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[20]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							<b>[21]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td>
							<b>[22]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[23] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<tr>
					<td><b>[24] Tên của tổ chức khai thay (nếu có): </b><xsl:value-of select="$tkchinh/Header/ToChucKThay/ct24"/></td>
				</tr>
				<tr>
					<td><b>[25]</b> Mã số thuế: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct25"/></td>
				</tr>
				<tr>
					<td><b>[26]</b> Địa chỉ: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct26"/></td>
				</tr>
				<tr>
					<td><b>[27]</b> Điện thoại: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct27"/></td>
					<td><b>[28]</b> Fax: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct28"/></td>
					<td><b>[29]</b> Email: <xsl:value-of select="$tkchinh/Header/ToChucKThay/ct29"/></td>
				</tr>
			</table>
		</div>
				
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 92/2015/TT-BTC ngày 15/6/2015 của Bộ Tài Chính'"/>
		 <xsl:call-template name="tkhaiHeader_01_CNKD">
		<xsl:with-param name="mauTKhai" select="'01/CNKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng cho cá nhân kinh doanh nộp thuế theo phương pháp khoán và cá nhân kinh doanh nộp thuế theo từng lần phát sinh )'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            
                      	<div> <b>A. KÊ KHAI THUẾ GIÁ TRỊ GIA TĂNG (GTGT), THUẾ THU NHẬP CÁ NHÂN (TNCN)</b> </div>	
							<br/>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c " rowspan="2"><b>Nhóm ngành nghề</b></td>
							<td class="align-c" rowspan="2"><b>Chỉ tiêu</b></td>
							<td class="align-c" colspan="2"><b>Thuế Giá trị gia tăng (GTGT)</b></td>
							<td class="align-c" colspan="2"><b>Thuế Thu nhập cá nhân (TNCN)</b></td>
							</tr>
						<tr>
								<td class="align-c">Doanh thu <br/> (a) </td>
								<td class="align-c">Số thuế phát sinh <br/>(b)</td>
								<td class="align-c">Doanh thu <br/>(c) </td>
								<td class="align-c">Số thuế phát sinh <br/>(d)</td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td>Phân phối, cung cấp hàng hóa (Tỷ lệ thuế GTGT 1%, thuế TNCN 0,5%)</td>
							<td class="align-c"><b>[30]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct30)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueGTGTPhatSinh/ct30)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct30)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueTNCNPhatSinh/ct30)"/></td>
						</tr>
						<tr>
							<td class="align-c">(2)</td>
							<td>Dịch vụ, xây dựng không bao thầu  nguyên vật liệu (Tỷ lệ thuế GTGT 5%, thuế TNCN 2%)</td>
							<td class="align-c"><b>[31]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct31)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueGTGTPhatSinh/ct31)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct31)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueTNCNPhatSinh/ct31)"/></td>
						</tr>
						<tr>
							<td class="align-c">(3)</td>
							<td>Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu nguyên vật liệu (Tỷ lệ thuế GTGT 3%, thuế TNCN 1,5%)</td>
							<td class="align-c"><b>[32]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct32)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueGTGTPhatSinh/ct32)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct32)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueTNCNPhatSinh/ct32)"/></td>
						</tr>
						<tr>
							<td class="align-c">(4)</td>
							<td>Hoạt động kinh doanh khác (Tỷ lệ thuế GTGT 2%, thuế TNCN 1%)</td>
							<td class="align-c"><b>[33]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct33)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueGTGTPhatSinh/ct33)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct33)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueTNCNPhatSinh/ct33)"/></td>
						</tr>
						<tr>
							<td class="align-c"/>
							<td class="align-c"><b>Tổng cộng:</b></td>
							<td class="align-c"><b>[34]</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueGTGT/ct34)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueGTGTPhatSinh/ct34)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuThueTNCN/ct34)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/ThueTNCNPhatSinh/ct34)"/></b></td>
						</tr>
					</table>
					<br/>
				<div> <b>Xác định nghĩa vụ thuế TNCN phải nộp:</b> </div>	<br/>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Chỉ tiêu</b></td>
							<td class="align-c"><b>Mã Chỉ tiêu</b></td>
							<td class="align-c"><b>Số tiền</b></td>
						</tr>
						<tr>
							<td class="align-c">1</td>
							<td>Doanh thu tính thuế TNCN do kinh doanh trong khu kinh tế</td>
							<td class="align-c"><b>[35]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct35)"/></td>
						</tr>
						<tr>
							<td class="align-c">2</td>
							<td>Số thuế TNCN được giảm trong khu kinh tế</td>
							<td class="align-c"><b>[36]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct36)"/></td> 
						</tr>
						<tr>
							<td class="align-c">3</td>
							<td>Số thuế TNCN phải nộp [37]=[34d]-[36]</td>
							<td class="align-c"><b>[37]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct37)"/></td>
						</tr>
					</table>
					<br/>
					
				<div> <b>B. KÊ KHAI THUẾ TIÊU THỤ ĐẶC BIỆT (TTĐB)</b> </div>	<br/>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Hàng hoá, dịch vụ chịu thuế tiêu thụ đặc biệt (TTĐB)</b></td>
							<td class="align-c"><b>Mã chỉ tiêu</b></td>
							<td class="align-c"><b>Đơn vị tính</b></td>
							<td class="align-c"><b>Doanh thu  tính thuế TTĐB</b></td>
							<td class="align-c"><b>Thuế suất</b></td>
							<td class="align-c"><b>Số thuế phải nộp</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
						</tr>
						<xsl:for-each select="$tkchinh/KKhaiThueTTDB/CTietKKhaiThueTTDB">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-c"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ct6"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td/>
						<td class="align-c"><b>Tổng cộng:</b></td>
						<td class="align-c"><b>[38]</b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/tong_ct5)"/></b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/tong_ct7)"/></b></td>
					</tr>
					</table>	<br/>	
							
				<div> <b>C. KÊ KHAI THUẾ/PHÍ BẢO VỆ MÔI TRƯỜNG HOẶC THUẾ TÀI NGUYÊN  </b> </div>	<br/>
				
						<table class="tkhai_table">
							<tr>
								<td class="align-c"><b>STT</b></td>
								<td class="align-c"><b>Chỉ tiêu</b></td>
								<td class="align-c"><b>Mã chỉ tiêu</b></td>
								<td class="align-c"><b>Đơn vị tính</b></td>
								<td class="align-c"><b>Sản lượng/ Số lượng</b></td>
								<td class="align-c"><b>Giá tính thuế tài nguyên/ mức thuế hoặc phí BVMT</b></td>
								<td class="align-c"><b>Thuế suất</b></td>
								<td class="align-c"><b>Số thuế phải nộp</b></td>
							</tr>
							<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7)</td>
								<td class="align-c">(8)</td>
							</tr>
							<tr>
								<td class="align-c"><b>1</b></td>
								<td colspan="7"><b>Khai thuế tài nguyên</b></td>
							</tr>
						<xsl:for-each select="$tkchinh/KKhaiTBVMT_TN/ThueTaiNguyen/CTietThueTaiNguyen">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-c"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="2"><b>Tổng cộng</b></td>
						<td class="align-c"><b>[39]</b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTBVMT_TN/ThueTaiNguyen/tongCong)"/></b></td>
					</tr>
					<tr>
						<td class="align-c"><b>2</b></td>
						<td colspan="7"><b>Khai thuế bảo vệ môi trường</b></td>
					</tr>
						<xsl:for-each select="$tkchinh/KKhaiTBVMT_TN/ThueBVMT/CTietThueBVMT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-c"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="2"><b>Tổng cộng</b></td>
						<td class="align-c"><b>[40]</b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTBVMT_TN/ThueBVMT/tongCong)"/></b></td>
					</tr>
					<tr>
						<td class="align-c"><b>3</b></td>
						<td colspan="7"><b>Khai phí bảo vệ môi trường</b></td>
					</tr>
						<xsl:for-each select="$tkchinh/KKhaiTBVMT_TN/PhiBVMT/CTietPhiBVMT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-c"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="2"><b>Tổng cộng</b></td>
						<td class="align-c"><b>[41]</b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTBVMT_TN/PhiBVMT/tongCong)"/></b></td>
					</tr>
					<xsl:call-template name="tkhaiFooter"/>
				
						</table>
							<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
		
					</xsl:template>	

</xsl:stylesheet>