<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01TKN_CNKD_283">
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
			<table class="ttinnnt_table" with="100%" border="0" cellpadding="0" cellspacing="0" stype="width:1100px;">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] </b>Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
					<b>[06] </b>Địa chỉ: </td>
				</tr>
				<tr>
					<td colspan="3">[06a] Số nhà, đường phố/xóm/ấp/thôn: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[06b] Xã/phường/đặc khu: <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[06c] Quận/Huyện/Thị xã/Thành phố thuộc tỉnh: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[06d] Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07] </b>Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[08] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[09]</b>E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
					<b>[10]</b> Trường hợp cá nhân kinh doanh chưa đăng ký thuế thì khai thêm các thông tin sau: 
					</td>
				</tr>
				<tr>
					<td colspan="2">[10a] Ngày sinh: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct10a_ngaySinh"/></td>
					<td colspan="2">[10b] Quốc tịch: <xsl:value-of select="$tkchinh/Header//CNKDChuaDangKyThue/ct10b_tenQuocTich"/></td>
				</tr>
				<tr>
					<td colspan="3">[10c] Số CMND/CCCD: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct10c_soCMND_CCCD"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">[10c.1] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/CNKDChuaDangKyThue/ct10c_1_ngayCap, 'dd/mm/yyyy')"/>

					</td>
					<td colspan="2">[10c.2] Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDChuaDangKyThue/ct10c_2_noiCap_ten"/>
					</td>
				</tr>
				<tr>
					<td colspan="3"> Trường hợp cá nhân kinh doanh chưa đăng ký thuế thì khai thêm các thông tin sau: 
					</td>
				</tr>
				<tr>
					<td colspan="3">[10d] Số hộ chiếu: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct10d_soHoChieu"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">[10d.1] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/CNKDKhongCoCMND_CCCD/ct10d_1_ngayCap, 'dd/mm/yyyy')"/>
					</td>
					<td colspan="2">[10d.2] Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct10d_2_noiCap_ten"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10đ] Số giấy thông hành (đối với thương nhân nước ngoài): <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct10dd_soGiayThongHanh"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">[10đ.1] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/CNKDKhongCoCMND_CCCD/ct10dd_1_ngayCap, 'dd/mm/yyyy')"/>
					</td>
					<td colspan="2">[10đ.2] Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct10dd_2_noiCap_ten"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10e] Số CMND biên giới (đối với thương nhân nước ngoài): <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct10e_soCMNDBienGioi"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">[10e.1] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/CNKDKhongCoCMND_CCCD/ct10e_1_ngayCap, 'dd/mm/yyyy')"/>
					</td>
					<td colspan="2">[10e.2] Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct10e_2_noiCap_ten"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10f] Số Giấy tờ chứng thực cá nhân khác: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct10f_soGiayToKhac"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">[10f.1] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/CNKDKhongCoCMND_CCCD/ct10f_1_ngayCap, 'dd/mm/yyyy')"/>
					</td>
					<td colspan="2">[10f.2] Nơi cấp: <xsl:value-of select="$tkchinh/Header/CNKDKhongCoCMND_CCCD/ct10f_2_noiCap_ten"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10g] Nơi đăng ký thường trú: </td>
				</tr>
				<tr>
					<td colspan="3">[10g.1] Số nhà, đường phố/xóm/thôn: <xsl:value-of select="$tkchinh/Header/CT10g/ct10g_soNha"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10g.2] Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/Header/CT10g/ct10g_tenPhuong"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10g.3] Quận/Huyện/Thị xã/ Thành phố thuộc tỉnh: <xsl:value-of select="$tkchinh/Header/CT10g/ct10g_tenQuan"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10g.4] Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/Header/CT10g/ct10g_tenTinh"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10h] Chỗ ở hiện tại: </td>
				</tr>
				<tr>
					<td colspan="3">[10h.1] Số nhà, đường phố/xóm/thôn: <xsl:value-of select="$tkchinh/Header/CT10h/ct10h_soNha"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10h.2] Xã/phường/đặc khu: <xsl:value-of select="$tkchinh/Header/CT10h/ct10h_tenPhuong"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10h.3] Quận/Huyện/Thị xã/ Thành phố thuộc tỉnh: <xsl:value-of select="$tkchinh/Header/CT10h/ct10h_tenQuan"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10h.4] Tỉnh/Thành phố: <xsl:value-of select="$tkchinh/Header/CT10h/ct10h_tenTinh"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10i] Giấy chứng nhận đăng ký hộ kinh doanh (nếu có): Số: <xsl:value-of select="$tkchinh/Header/CT10i/ct10i_soGiayTo"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">[10i.1] Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/CT10i/ct10i_ngayCap, 'dd/mm/yyyy')"/>
					</td>
					<td colspan="2">[10i.2] Cơ quan cấp: <xsl:value-of select="$tkchinh/Header/CT10i/ct10i_coQuanCap"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">[10k] Vốn kinh doanh (đồng): <xsl:value-of select="ihtkk:formatNumber($tkchinh/Header/ct10k)"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
				    <tr>
						<td colspan="3"><br/><b>[11] Tên đại lý thuế (nếu có): </b></td>
				    </tr>
					<tr>
						<td colspan="3"><b>[12] </b>Mã số thuế: </td>
					</tr>		
					<tr>
						<td>
							<b>[13] </b>Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
					<tr>
					<td>
					<b>[14]</b> Văn bản uỷ quyền (nếu có): Số <xsl:value-of select="$tkchinh/Header/CT14/soVanBanUQ"/>
					</td>
					<td colspan="2">  Ngày  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT14/ngayVanBanUQ,'dd')"/> tháng  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct14_ngay,'mm')"/> năm  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct14_ngay,'yyyy')"/>
					</td> 
					</tr>
				</xsl:if>
				
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[11] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12] </b>Mã số thuế:
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[13] </b>Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
					<tr>
					<td>
					<b>[14]</b> Văn bản uỷ quyền (nếu có): Số  <xsl:value-of select="$tkchinh/Header/CT14/soVanBanUQ"/>
					</td>
					<td colspan="2"> Ngày  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT14/ngayVanBanUQ,'dd')"/> tháng  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct14_ngay,'mm')"/> năm  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct14_ngay,'yyyy')"/>
					</td> 
					</tr>
				</xsl:if>
					
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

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
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 40/2021/TT-BTC ngày 01/6/2021 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:call-template name="tkhaiHeader_01TKN_CNKD_283">
		<xsl:with-param name="mauTKhai" select="'01/TKN-CNKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân trực tiếp ký hợp đồng làm đại lý xổ số, bảo hiểm, bán hàng đa cấp, hoạt động kinh doanh khác chưa khấu trừ, nộp thuế trong năm)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
        <div class="content">
			
		<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="3"><b>STT</b></td>
						<td class="align-c" rowspan="3"><b>Chỉ tiêu</b></td>
						<td class="align-c" rowspan="3"><b>Mã chỉ tiêu</b></td>
						<td class="align-c" rowspan="2"><b>Tổng doanh thu trong năm</b></td>
						<td class="align-c" colspan="2"><b>Số thuế phải nộp</b></td>
						<td class="align-c" colspan="2"><b>Số thuế đã khấu trừ, đã tạm nộp</b></td>
						<td class="align-c" colspan="2"><b>Số thuế phải nộp thêm</b></td>
						<td class="align-c" colspan="2"><b>Số thuế nộp thừa</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>GTGT</b></td>
						<td class="align-c"><b>TNCN</b></td>
						<td class="align-c"><b>GTGT</b></td>
						<td class="align-c"><b>TNCN</b></td>
						<td class="align-c"><b>GTGT</b></td>
						<td class="align-c"><b>TNCN</b></td>
						<td class="align-c"><b>GTGT</b></td>
						<td class="align-c"><b>TNCN</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>(a)</b></td>
						<td class="align-c"><b>(b)</b></td>
						<td class="align-c"><b>(c)</b></td>
						<td class="align-c"><b>(d)</b></td>
						<td class="align-c"><b>(đ)</b></td>
						<td class="align-c"><b>(e)=(b)-(d)</b></td>
						<td class="align-c"><b>(g)=(c)-(đ)</b></td>
						<td class="align-c"><b>(h)=(d)-(b)</b></td>
						<td class="align-c"><b>(i)=(đ)-(c)</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>1</b></td>
						<td><b>Hoạt động đại lý xổ số</b></td>
						<td class="align-c"><b>[15]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TongDoanhThuTrongNam/ct15)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/ct15)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNop/ct15)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTDaKhauTruTamNop/ct15)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNDaKhauTruTamNop/ct15)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNopThem/ct15)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNopThem/ct15)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTNopThua/ct15)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNNopThua/ct15)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>2</b></td>
						<td><b>Hoạt động đại lý bảo hiểm</b></td>
						<td class="align-c"><b>[16]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TongDoanhThuTrongNam/ct16)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/ct16)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNop/ct16)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTDaKhauTruTamNop/ct16)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNDaKhauTruTamNop/ct16)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNopThem/ct16)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNopThem/ct16)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTNopThua/ct16)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNNopThua/ct16)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>3</b></td>
						<td><b>Hoạt động bán hàng đa cấp</b></td>
						<td class="align-c"><b>[17]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TongDoanhThuTrongNam/ct17)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/ct17)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNop/ct17)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTDaKhauTruTamNop/ct17)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNDaKhauTruTamNop/ct17)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNopThem/ct17)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNopThem/ct17)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTNopThua/ct17)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNNopThua/ct17)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>4</b></td>
						<td><b>Hoạt động kinh doanh được trả thu nhập từ nước ngoài</b></td>
						<td class="align-c"><b>[18]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TongDoanhThuTrongNam/ct18)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/ct18)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNop/ct18)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTDaKhauTruTamNop/ct18)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNDaKhauTruTamNop/ct18)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNopThem/ct18)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNopThem/ct18)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTNopThua/ct18)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNNopThua/ct18)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>5</b></td>
						<td><b>Hoạt động kinh doanh khác</b></td>
						<td class="align-c"><b>[19]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TongDoanhThuTrongNam/ct19)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/ct19)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNop/ct19)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTDaKhauTruTamNop/ct19)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNDaKhauTruTamNop/ct19)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNopThem/ct19)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNopThem/ct19)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTNopThua/ct19)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNNopThua/ct19)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>6</b></td>
						<td><b>Tổng cộng</b></td>
						<td class="align-c"><b>[20]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TongDoanhThuTrongNam/ct20)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNop/ct20)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNop/ct20)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTDaKhauTruTamNop/ct20)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNDaKhauTruTamNop/ct20)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTPhaiNopThem/ct20)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNPhaiNopThem/ct20)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueGTGTNopThua/ct20)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ThueTNCNNopThua/ct20)"/></td>
					</tr>
				</table>
		</div>	
		</div>
		<xsl:call-template name="tkhaiFooter"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>

	</xsl:template>		
</xsl:stylesheet>