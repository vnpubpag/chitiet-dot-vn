<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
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
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_04_DTV_TNCN_283">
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
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='Q'">[10b] 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
						<xsl:if test="$kieuKy='M'">[01b]  
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
						<xsl:if test="$kieuKy='D'">[01a] Lần phát sinh 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>	
					</td>	
				</tr>	
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung  lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/caNhanDuocMienGiamThue= 'true'"> [X] Cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần (*) 
						</xsl:if>
						<xsl:if test="$tkchinh/Header/caNhanDuocMienGiamThue= 'false'">[ ] Cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần (*) 
						</xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/caNhanDuocMienGiamThue= '1'"> [X] Cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần (*) 
						</xsl:if>
						<xsl:if test="$tkchinh/Header/caNhanDuocMienGiamThue= '0'">[ ] Cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần (*) 
						</xsl:if>
					</td>

				</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/toChucKhaiThayChoCaNhan= 'true'"> [X] Tổ chức khai thuế thay cho nhiều cá nhân
						</xsl:if>
						<xsl:if test="$tkchinh/Header/toChucKhaiThayChoCaNhan= 'false'">[ ] Tổ chức khai thuế thay cho nhiều cá nhân
						</xsl:if>
					</td>
					</tr>
				<tr>
					<td class="align-l">
						<xsl:if test="$tkchinh/Header/toChucKhaiThayChoCaNhan= '1'"> [X] Tổ chức khai thuế thay cho nhiều cá nhân
						</xsl:if>
						<xsl:if test="$tkchinh/Header/toChucKhaiThayChoCaNhan= '0'">[ ] Tổ chức khai thuế thay cho nhiều cá nhân
						</xsl:if>
					</td>
				</tr>
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Xã/phường/đặc khu: <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>
					</td>
					<!-- <td>
						<b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td> -->
					<td colspan="2">
						<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[12] Tên tổ chức, cá nhân khai thay (nếu  có): </b><xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct12_ten_caNhanKhaiThay"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[13] Mã số thuế: </b>
							<xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct13_mst_caNhanKhaiThay"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[14] </b> Địa chỉ: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct14_dchi_caNhankhaiThay"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[15]</b> Xã/phường/đặc khu: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct15_tenXa"/>
					</td>
					<!-- <td>
						<b>[15]</b> Quận/Huyện: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct15_tenQuanHuyen"/>
					</td> -->
					<td colspan="2">
						<b>[16]</b> Tỉnh/Thành phố: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct16_tenTinh"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[17] </b> Điện thoại: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct17_dthoai"/>
					</td>
					<td>
						<b>[18] </b>Fax: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct18_fax"/>
					</td>
					<td>
						<b>[19]</b> E-mail: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct19_email"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[20] Tên đại lý thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[21] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[22] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[20] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[21] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[22] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td> Ngày:
                        </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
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
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_04_DTV_TNCN_283">
			<xsl:with-param name="mauTKhai" select="'04/DTV-TNCN'"/>
			<xsl:with-param name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
			<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân nhận cổ tức bằng chứng khoán, lợi tức ghi tăng vốn, chứng khoán thưởng cho cổ đông hiện hữu khi chuyển nhượng và tổ chức, cá nhân khai thuế thay, nộp thuế thay cho cá nhân)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
			<div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                <table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="2"><b>STT</b></td>
						<td class="align-c" colspan="2"><b>Tổ chức phát hành</b></td>
						<td class="align-c" rowspan="2"><b>Mã chứng khoán</b></td>
						<td class="align-c" rowspan="2"><b>Số lượng chứng khoán</b></td>
						<td class="align-c" rowspan="2"><b>Mệnh giá chứng khoán</b></td>
						<td class="align-c" rowspan="2"><b>Tổng giá trị cổ tức (hoặc lợi tức) được chia theo mệnh giá</b></td>
						<td class="align-c" rowspan="2"><b>Tổng giá trị theo giá sổ sách kế toán (hoặc theo giá thị trường)</b></td>
						<td class="align-c" rowspan="2"><b>Thuế phải nộp</b></td>	
					</tr>
					<tr>
						<td class="align-c"><b>Tên tổ chức phát hành</b></td>
						<td class="align-c"><b>Mã số thuế tổ chức phát hành</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>[23]</b></td>
						<td class="align-c"><b>[24a]</b></td>
						<td class="align-c"><b>[24b]</b></td>
						<td class="align-c"><b>[25]</b></td>
						<td class="align-c"><b>[26]</b></td>
						<td class="align-c"><b>[27]</b></td>
						<td class="align-c"><b>[28]</b></td>
						<td class="align-c"><b>[29]</b></td>
						<td class="align-c"><b>[30]</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>I</b></td>
						<td class="align-l" colspan="5"><b>Chứng khoán trả thay cổ tức</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChungKhoanTraThayCoTuc/ct31)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChungKhoanTraThayCoTuc/ct32)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChungKhoanTraThayCoTuc/ct33)"/></b></td>
					</tr>
					<xsl:for-each select="$tkchinh/ChungKhoanTraThayCoTuc/NDungCKhoanTraThayCTuc">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="ToChucPhatHanh/ct24_ten"/></td>
							<td class="align-c"><xsl:value-of select="ToChucPhatHanh/ct24_ma"/></td>
							<td class="align-c"><xsl:value-of select="ct25_maChungKhoan"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct26)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct27)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct28)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct29)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct30)"/></td>
						</tr>
					</xsl:for-each>					 											
						<tr>
							<td class="align-c"><b>II</b></td>
							<td class="align-l" colspan="5"><b>Chứng khoán thưởng cho cổ đông hiện hữu</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChungKhoanThuongChoCoDong/ct34)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChungKhoanThuongChoCoDong/ct35)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ChungKhoanThuongChoCoDong/ct36)"/></b></td>
						</tr>
					<xsl:for-each select="$tkchinh/ChungKhoanThuongChoCoDong/NDungCKhoanThuongChoCoDong">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="ToChucPhatHanh/ct24_ten"/></td>
							<td class="align-c"><xsl:value-of select="ToChucPhatHanh/ct24_ma"/></td>
							<td class="align-c"><xsl:value-of select="ct25_maChungKhoan"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct26)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct27)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct28)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct29)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct30)"/></td>
						</tr>
					</xsl:for-each>	
						<tr>
							<td class="align-c"><b>III</b></td>
							<td class="align-l" colspan="5"><b>Lợi tức ghi tăng vốn </b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/LoiTucGhiTangVon/ct37)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/LoiTucGhiTangVon/ct38)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/LoiTucGhiTangVon/ct39)"/></b></td>
						</tr>
					<xsl:for-each select="$tkchinh/LoiTucGhiTangVon/NDungLoiTucGhiTangVon">
						<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ToChucPhatHanh/ct24_ten"/></td>
							  <td class="align-c"><xsl:value-of select="ToChucPhatHanh/ct24_ma"/></td>
							  <td class="align-c">\</td>
							  <td class="align-c">\</td>
							  <td class="align-c">\</td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct28)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct29)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct30)"/></td>
							</tr>
					</xsl:for-each>	
						<tr>
							<td/>
							<td class="align-c" colspan="5 "><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></b></td>
						</tr>
				</table>
			</div>	
		</div>
		<xsl:call-template name="tkhaiFooter_TT80"/>
		<div><b><u><i>Ghi chú:</i></u></b>
		    (*) Trường hợp cá nhân được miễn, giảm thuế theo Hiệp định tránh đánh thuế hai lần thì nộp hồ sơ khai thuế của lần khai thuế đầu tiên cùng với Hồ sơ thông báo miễn, giảm thuế theo Hiệp định theo quy định.	</div>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>