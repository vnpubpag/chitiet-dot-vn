<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_XNCG_DNMT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:65%;text-align:center"/>
					<td style="width:35% ; vertical-align: top;" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table><br/>
			<table>
				<tr>
					<td style="width:50%;text-align:center">
							<b><xsl:value-of select="$tkchinh/ct4_cqcq"/><xsl:value-of select="$tkchinh/ct5_ckvt"/></b>
							<br/>
							<b>CHƯƠNG TRÌNH, DỰ ÁN PHI<br/>CHÍNH PHỦ NƯỚC NGOÀI<br/>TẠI VIỆT NAM</b>
							<br/>────────────<br/>
					</td>
					<td style="width:50%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>────────────<br/>
					</td>
				</tr>
				<tr>
					<td style="width:50%;text-align:center">
                            Số: <xsl:value-of select="$tkchinh/so_vban"/>
					</td>
					<td style="width:50%;text-align:center">
							<i>
								Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/>								
                                tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm 
                                <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
							</i>
					</td>
				</tr>
			</table>
		</div><br/>

	</xsl:template>
     
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 96/2016/TT-BTC ngày 28/6/2016 của Bộ Tài Chính)'"/>
		<xsl:call-template name="tkhaiHeader_01_XNCG_DNMT">
			<xsl:with-param name="mauTKhai" select="'01/XNCG - ĐNMT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							 Lần đầu: [X]           Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							 Lần đầu: [ ]           Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
				</td>
			</table>
		</div>	
		<div style="width:90%;padding-top: 6pt;text-align:center"><b>Kính gửi: </b><xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div><br/>
		<div>          Thực hiện Quyết định số 06/2016/QĐ-TTg ngày 22/02/2016 của Thủ tướng Chính phủ về việc miễn thuế thu nhập cá nhân đối với chuyên gia nước ngoài thực hiện chương trình, dự án viện trợ phi Chính phủ nước ngoài tại Việt Nam và Thông tư số 96/2016/TT-BTC ngày 28/6/2016 của Bộ Tài Chính về việc hướng dẫn hồ sơ, thủ tục miễn thuế thu nhập cá nhân đối với Chuyên gia nước ngoài thực hiện chương trình, dự án viện trợ phi Chính phủ nước ngoài tại Việt Nam.</div>
		<div>          <xsl:value-of select="$tkchinh/ct4_cqcq"/><xsl:value-of select="$tkchinh/ct5_ckvt"/> thực hiện chương trình, dự án viện trợ phi Chính phủ nước ngoài tại Việt Nam xác nhận Chuyên gia nước ngoài và Đề nghị miễn thuế thu nhập cá nhân như sau:</div>
		<div>          1. Tên chương trình, dự án viện trợ PCPNN: <xsl:value-of select="$tkchinh/ct1_ten_ChuongTrinhDuAn"/></div>
		<div>          2. Bên tài trợ: <xsl:value-of select="$tkchinh/ct2_ten_NhaTaiTro"/></div>
		<div>          3. Văn kiện chương trình, dự án, được <xsl:value-of select="$tkchinh/CT3/ct3_ten_nguoiPheDuyet"/> phê duyệt tại văn bản số <xsl:value-of select="$tkchinh/CT3/ct3_soVanBan"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT3/ct3_ngay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT3/ct3_ngay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT3/ct3_ngay,'yyyy')"/> của <xsl:value-of select="$tkchinh/CT3/ct3_ten_CoQuan"/></div>
		<div>          4. Cơ quan chủ quản: <xsl:value-of select="$tkchinh/ct4_cqcq"/></div>
		<div>          5. Chủ Khoản viện trợ PCPNN: <xsl:value-of select="$tkchinh/ct5_ckvt"/></div>
		<div>          6. Tổng ngân sách chương trình, dự án viện trợ: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct6_tong_NganSach)"/></div>
		<div>          7. Thời hạn thực hiện chương trình, dự án tại Việt Nam: từ tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT7/tuNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT7/tuNgay,'yyyy')"/> đến tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT7/denNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT7/denNgay,'yyyy')"/></div>
		<div>          8. Địa Điểm thực hiện chương trình, dự án: <xsl:value-of select="$tkchinh/ct8_diaDiem"/></div>
		<div>          9. Xác nhận các cá nhân theo danh sách dưới đây là Chuyên gia nước ngoài và đề nghị được miễn thuế thu nhập cá nhân theo quy định tại Quyết định số 06/2016/QĐ-TTg ngày 22/02/2016 của Thủ tướng Chính phủ và hướng dẫn tại Thông tư số 96/2016/TT-BTC ngày 28/6/2016 của Bộ Tài chính:</div><br/>
		
		<div class="ndungtkhai_div">
            <div class="content">
				<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="2"> <b>STT</b></td>
						<td class="align-c" rowspan="2"><b>Họ và tên</b></td>
						<td class="align-c" rowspan="2"><b>Quốc tịch</b></td>
						<td class="align-c" rowspan="2"><b>Số hộ chiếu</b></td>
						<td class="align-c" colspan="2"><b>Thời hạn thực hiện Hợp đồng </b></td>
						<td class="align-c" rowspan="2"><b>Thu nhập được miễn thuế (theo Hợp đồng)</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>Từ ngày</b></td>
						<td class="align-c"><b>Đến ngày</b></td>
					</tr>
					<tr>
						<td class="align-c"> <b>[1]</b></td>
						<td class="align-c"><b>[2]</b></td>
						<td class="align-c"><b>[3]</b></td>
						<td class="align-c"><b>[4]</b></td>
						<td class="align-c"><b>[5]</b></td>
						<td class="align-c"><b>[5.1]</b></td>
						<td class="align-c"><b>[6]</b></td>
					</tr>
					<xsl:for-each select="$tkchinh/CT9/CTiet">
						<xsl:variable name="currentRows1" select="position()"/>																
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
							<td class="align-l"><xsl:value-of select="ct9_hoTen"/></td>
							<td class="align-l"><xsl:value-of select="ct9_tenQuocTich"/></td>
							<td class="align-c"><xsl:value-of select="ct9_soHoChieu"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct9_tuNgay,'dd/mm/yyyy')"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct9_denNgay,'dd/mm/yyyy')"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9_thuNhap)"/></td>
						</tr>														 
					</xsl:for-each>
					<tr>
						<td/>
						<td colspan="5" class="align-l">Tổng cộng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT9/tongThuNhap)"/></td>
					</tr>
				</table>
			</div>	
		</div>	
	<div style="padding-top: 5pt">          3. Tài liệu gửi kèm:</div>	
	<div>
		<xsl:for-each select="$tkchinh/HoSoDinhKem/CTiet">
				<xsl:variable name="currentRows1" select="position()"/>																
				<div style="padding-top: 5pt;text-align:justify">                    (<xsl:value-of select="$currentRows1"/>) <xsl:value-of select="ten_HSo"/></div>													 
		</xsl:for-each>
	</div>			

	<br/><span>          Tôi xin cam đoan nội dung xác nhận trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã xác nhận./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="40%"/>
				<td width="60%" class="align-c">
					<b>ĐẠI DIỆN CÓ THẨM QUYỀN CỦA CƠ QUAN CHỦ QUẢN/CHỦ KHOẢN VIỆN TRỢ PCPNN TẠI VIỆT NAM</b>
					<br/>
					<i> (Ký, ghi rõ họ tên và đóng dấu (nếu có))</i><br/><br/><br/><br/>
					<xsl:value-of select="$ttkthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>	
		</table>
		<br/>
		</div>

	</xsl:template>
</xsl:stylesheet>